import re
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer

BASE = "/var/www/subs"
PAT = re.compile(r"^/[A-Za-z0-9_-]{8,64}\.m3u$")

class H(SimpleHTTPRequestHandler):
    def __init__(self, *a, **kw):
        super().__init__(*a, directory=BASE, **kw)
    def send_head(self):
        if not PAT.match(self.path.split("?")[0]):
            self.send_error(404)
            return None
        return super().send_head()
    def list_directory(self, path):
        self.send_error(404)
        return None
    def log_message(self, *a):
        pass

ThreadingHTTPServer(("0.0.0.0", 8080), H).serve_forever()
