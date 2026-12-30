"""Kleiner Ersatz für Ollama im CI (nur 127.0.0.1): antwortet mit einem
festen Wochenplan, damit das KI-Gateway des Hubs prüfbar ist."""
import http.server
import json

PLAN = {"days": [
    {"day": 0, "title": "Ofenkartoffeln", "ingredients": ["1 kg Kartoffeln", "2 EL Olivenöl"],
     "steps": ["Schneiden", "Backen"], "reason": "schnell"},
    {"day": 1, "title": "Käsespätzle", "ingredients": ["400 g Spätzle", "200 g Bergkäse"]},
]}


class Handler(http.server.BaseHTTPRequestHandler):
    def _send(self, body):
        data = json.dumps(body).encode()
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0))
        body = json.loads(self.rfile.read(n) or b"{}")
        self._send({"model": body.get("model"), "done": True, "prompt_eval_count": 10, "eval_count": 20,
                    "message": {"role": "assistant", "content": json.dumps(PLAN)}})

    def do_GET(self):
        self._send({"models": []})

    def log_message(self, *args):
        pass


http.server.HTTPServer(("127.0.0.1", 11999), Handler).serve_forever()
