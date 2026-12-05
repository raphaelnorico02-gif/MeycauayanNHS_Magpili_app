"""Start the SHS Portal locally and open it in the default browser."""
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import threading
import webbrowser

ROOT = Path(__file__).resolve().parent
HOST = "127.0.0.1"
PORTS = range(8080, 8091)

class PortalHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(ROOT), **kwargs)

server = None
for port in PORTS:
    try:
        server = ThreadingHTTPServer((HOST, port), PortalHandler)
        break
    except OSError:
        continue

if server is None:
    raise SystemExit("Could not find an available port from 8080 to 8090. Close another local server and try again.")

url = f"http://localhost:{server.server_address[1]}"
print("\nSHS Portal is running!")
print(f"Website: {url}")
print("Keep this window open while using the portal.")
print("To stop the server, press CTRL + C.\n")
threading.Timer(1.0, lambda: webbrowser.open(url)).start()
try:
    server.serve_forever()
except KeyboardInterrupt:
    print("\nStopping SHS Portal...")
finally:
    server.server_close()
