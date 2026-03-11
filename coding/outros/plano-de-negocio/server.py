#!/usr/bin/env python3
"""
Plano de Negócio — Backend Server
Serves static files and provides a JSON API for plan persistence.
Plans are stored as individual JSON files in the data/ directory.
"""

import http.server
import json
import os
import urllib.parse

PORT = 3001
DATA_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data')
STATIC_DIR = os.path.dirname(os.path.abspath(__file__))

os.makedirs(DATA_DIR, exist_ok=True)


class PlanServer(http.server.SimpleHTTPRequestHandler):
    """HTTP handler with API routes for plan CRUD and static file serving."""

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=STATIC_DIR, **kwargs)

    # ---------- routing ----------

    def do_GET(self):
        parsed = urllib.parse.urlparse(self.path)
        if parsed.path == '/api/plans':
            self._get_all_plans()
        elif parsed.path.startswith('/api/plans/'):
            plan_id = parsed.path.split('/api/plans/')[1]
            self._get_plan(plan_id)
        else:
            super().do_GET()

    def do_POST(self):
        parsed = urllib.parse.urlparse(self.path)
        if parsed.path == '/api/plans':
            self._save_plan()
        else:
            self._send_json(404, {'error': 'Not found'})

    def do_PUT(self):
        parsed = urllib.parse.urlparse(self.path)
        if parsed.path.startswith('/api/plans/'):
            self._save_plan()
        else:
            self._send_json(404, {'error': 'Not found'})

    def do_DELETE(self):
        parsed = urllib.parse.urlparse(self.path)
        if parsed.path.startswith('/api/plans/'):
            plan_id = parsed.path.split('/api/plans/')[1]
            self._delete_plan(plan_id)
        else:
            self._send_json(404, {'error': 'Not found'})

    def do_OPTIONS(self):
        """Handle CORS preflight."""
        self.send_response(204)
        self._cors_headers()
        self.end_headers()

    # ---------- API handlers ----------

    def _get_all_plans(self):
        """Return list of all saved plans."""
        plans = []
        for fname in sorted(os.listdir(DATA_DIR)):
            if fname.endswith('.json'):
                filepath = os.path.join(DATA_DIR, fname)
                try:
                    with open(filepath, 'r', encoding='utf-8') as f:
                        plans.append(json.load(f))
                except (json.JSONDecodeError, IOError):
                    continue
        self._send_json(200, plans)

    def _get_plan(self, plan_id):
        """Return a single plan by id."""
        filepath = os.path.join(DATA_DIR, f'{plan_id}.json')
        if not os.path.exists(filepath):
            self._send_json(404, {'error': 'Plano não encontrado'})
            return
        with open(filepath, 'r', encoding='utf-8') as f:
            self._send_json(200, json.load(f))

    def _save_plan(self):
        """Save (create or update) a plan."""
        try:
            content_length = int(self.headers.get('Content-Length', 0))
            body = self.rfile.read(content_length).decode('utf-8')
            plan = json.loads(body)
        except (json.JSONDecodeError, ValueError) as e:
            self._send_json(400, {'error': f'JSON inválido: {e}'})
            return

        plan_id = plan.get('id')
        if not plan_id:
            self._send_json(400, {'error': 'Campo "id" é obrigatório'})
            return

        filepath = os.path.join(DATA_DIR, f'{plan_id}.json')
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(plan, f, ensure_ascii=False, indent=2)

        self._send_json(200, {'ok': True, 'id': plan_id})

    def _delete_plan(self, plan_id):
        """Delete a plan by id."""
        filepath = os.path.join(DATA_DIR, f'{plan_id}.json')
        if os.path.exists(filepath):
            os.remove(filepath)
        self._send_json(200, {'ok': True, 'id': plan_id})

    # ---------- helpers ----------

    def _cors_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')

    def _send_json(self, status, data):
        body = json.dumps(data, ensure_ascii=False).encode('utf-8')
        self.send_response(status)
        self.send_header('Content-Type', 'application/json; charset=utf-8')
        self._cors_headers()
        self.send_header('Content-Length', len(body))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, fmt, *args):
        """Shorter log format."""
        print(f'[{self.log_date_time_string()}] {fmt % args}')


if __name__ == '__main__':
    print(f'🚀 Servidor Plano de Negócio a correr em http://localhost:{PORT}')
    print(f'📁 Dados guardados em: {DATA_DIR}')
    server = http.server.HTTPServer(('0.0.0.0', PORT), PlanServer)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print('\n🛑 Servidor parado.')
        server.server_close()
