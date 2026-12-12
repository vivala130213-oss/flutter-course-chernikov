"""Локальный учебный ресурс fishes. Запуск из корня проекта."""
import json
import re
import time
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path

data = Path(__file__).with_name("data.json")
if not data.exists():
    data.write_bytes(data.with_name("fish.json").read_bytes())


class Catalog(BaseHTTPRequestHandler):
    def allowed(self):
        origin = self.headers.get("Origin", "")
        if origin and not re.fullmatch(r"http://(localhost|127[.]0[.]0[.]1)(:[0-9]+)?", origin):
            self.send_error(403)
            return False
        if self.path != "/fishes":
            self.send_error(404)
            return False
        return True

    def headers_for_app(self):
        if self.headers.get("Origin"):
            self.send_header("Access-Control-Allow-Origin", self.headers["Origin"])
        self.send_header("Vary", "Origin")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")

    def respond(self, obj, status):
        raw = json.dumps(obj, ensure_ascii=False).encode()
        self.send_response(status)
        self.headers_for_app()
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)

    def do_OPTIONS(self):
        if self.allowed():
            self.send_response(204)
            self.headers_for_app()
            self.end_headers()

    def do_GET(self):
        if self.allowed():
            time.sleep(1.6)
            self.respond(json.loads(data.read_bytes()), 200)

    def do_POST(self):
        if not self.allowed():
            return
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 8192:
                raise ValueError
            obj = json.loads(self.rfile.read(size))
            title = obj["title"].strip()
            description = obj.get("description", "").strip()
            if not title or len(title) > 100 or len(description) > 500:
                raise ValueError
        except (AttributeError, TypeError, KeyError, ValueError):
            return self.respond({"error": "Некорректная карточка"}, 400)
        items = json.loads(data.read_bytes())
        item = dict(id=str(len(items) + 1), title=title, description=description)
        data.write_text(json.dumps(items + [item], ensure_ascii=False), encoding="utf-8")
        self.respond(item, 201)


if __name__ == "__main__":
    HTTPServer(("127.0.0.1", 8134), Catalog).serve_forever()
