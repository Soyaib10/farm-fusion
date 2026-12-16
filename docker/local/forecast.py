import json,time
from http.server import BaseHTTPRequestHandler, HTTPServer
class Forecast(BaseHTTPRequestHandler):
    def do_GET(self):
        data = [{"dt":int(time.time())+10800*i,"main":{"temp":34,"humidity":80},"rain":{"3h":4},"wind":{"speed":3}} for i in range(1,9)]
        self.send_response(200)
        self.send_header("Content-Type","application/json")
        self.end_headers()
        self.wfile.write(json.dumps({"list":data}).encode())
HTTPServer(("",8000),Forecast).serve_forever()
