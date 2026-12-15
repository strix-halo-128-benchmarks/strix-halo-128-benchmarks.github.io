#!/usr/bin/env python3
"""Cookie-free visit counter for the strix-halo benchmark pages.

GET /hit?p=/index.html  -> increments, returns {"today": N, "total": T}
GET /count?p=/index.html -> read-only, same shape

No cookies, no stored IPs. A visitor is identified per day by HMAC-SHA256 of
(daily random salt, client IP, User-Agent, page), truncated to 16 hex chars.
The salt table is rotated daily and old salts are dropped, so the hashes cannot
be correlated across days. Only aggregate counts are stored.

Usage: counter.py [port]   (binds 127.0.0.1 by default; set BIND=0.0.0.0 for a proxy)
"""
import hashlib, hmac, json, os, secrets, sqlite3, sys, threading
from datetime import date
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlparse, parse_qs

DB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "visits.db")
ALLOW = os.environ.get("ALLOW_ORIGIN", "https://strix-halo-128-benchmarks.github.io")
BIND = os.environ.get("BIND", "127.0.0.1")
PAGES = {"/", "/index.html", "/16gb.html", "/leaderboards.html", "/instrument.html",
         "/changelog.html", "/retired.html"}
lock = threading.Lock()


def db():
    c = sqlite3.connect(DB, timeout=10)
    c.execute("CREATE TABLE IF NOT EXISTS salts (day TEXT PRIMARY KEY, salt TEXT NOT NULL)")
    c.execute("CREATE TABLE IF NOT EXISTS days (page TEXT, day TEXT, uniques INTEGER NOT NULL DEFAULT 0,"
              " hits INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (page, day))")
    c.execute("CREATE TABLE IF NOT EXISTS seen (page TEXT, day TEXT, vid TEXT, PRIMARY KEY (page, day, vid))")
    return c


def salt_for(c, day):
    r = c.execute("SELECT salt FROM salts WHERE day=?", (day,)).fetchone()
    if r:
        return r[0]
    s = secrets.token_hex(16)
    c.execute("INSERT INTO salts(day, salt) VALUES (?,?)", (day, s))
    c.execute("DELETE FROM salts WHERE day<>?", (day,))
    c.execute("DELETE FROM seen WHERE day<>?", (day,))
    return s


def normalise(path):
    p = (path or "/").split("?")[0]
    if p.endswith("/"):
        p += "index.html"
    return p if p in PAGES else None


class H(BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def _cors(self):
        self.send_header("Access-Control-Allow-Origin", ALLOW)
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Type", "application/json; charset=utf-8")

    def _reply(self, obj, code=200):
        b = json.dumps(obj).encode()
        self.send_response(code)
        self._cors()
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_OPTIONS(self):
        self.send_response(204)
        self._cors()
        self.send_header("Access-Control-Allow-Methods", "GET")
        self.end_headers()

    def do_GET(self):
        u = urlparse(self.path)
        if u.path not in ("/hit", "/count"):
            return self._reply({"error": "not found"}, 404)
        q = parse_qs(u.query)
        page = normalise((q.get("p") or ["/"])[0])
        if not page:
            return self._reply({"error": "unknown page"}, 400)
        day = date.today().isoformat()
        xff = self.headers.get("X-Forwarded-For", "")
        ip = (xff.split(",")[0].strip() if xff else self.client_address[0])
        ua = self.headers.get("User-Agent", "")[:300]
        with lock:
            c = db()
            salt = salt_for(c, day)
            vid = hmac.new(salt.encode(), f"{ip}|{ua}|{page}".encode(), hashlib.sha256).hexdigest()[:16]
            new = 0
            if u.path == "/hit":
                c.execute("INSERT OR IGNORE INTO days(page, day, uniques, hits) VALUES (?,?,0,0)", (page, day))
                c.execute("UPDATE days SET hits=hits+1 WHERE page=? AND day=?", (page, day))
                if c.execute("INSERT OR IGNORE INTO seen(page, day, vid) VALUES (?,?,?)", (page, day, vid)).rowcount:
                    c.execute("UPDATE days SET uniques=uniques+1 WHERE page=? AND day=?", (page, day))
                    new = 1
            today, total = c.execute(
                "SELECT COALESCE((SELECT uniques FROM days WHERE page=? AND day=?),0),"
                " COALESCE((SELECT SUM(uniques) FROM days WHERE page=?),0)", (page, day, page)).fetchone()
            c.commit()
            c.close()
        self._reply({"page": page, "today": today, "total": total, "new": new})


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8091
    ThreadingHTTPServer((BIND, port), H).serve_forever()
