# Lokaler Vorschau-Server mit Range-Support (damit Audio spulbar ist)
import http.server,os,re,sys,io
class H(http.server.SimpleHTTPRequestHandler):
    def send_head(self):
        r=self.headers.get('Range');p=self.translate_path(self.path)
        if not r or not os.path.isfile(p): return super().send_head()
        a,b=re.match(r'bytes=(\d*)-(\d*)',r).groups();n=os.path.getsize(p)
        a=int(a or 0);b=int(b) if b else n-1
        with open(p,'rb') as f: f.seek(a);data=f.read(b-a+1)
        self.send_response(206);self.send_header('Content-Type',self.guess_type(p))
        self.send_header('Content-Range',f'bytes {a}-{b}/{n}');self.send_header('Content-Length',str(len(data)))
        self.send_header('Accept-Ranges','bytes');self.end_headers()
        return io.BytesIO(data)
os.chdir(sys.argv[2]);http.server.ThreadingHTTPServer(('',int(sys.argv[1])),H).serve_forever()
