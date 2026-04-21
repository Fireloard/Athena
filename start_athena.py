#!/usr/bin/env python3
import http.server
import socketserver
import webbrowser
import os
import sys

PORT = 8080
DIRECTORY = os.path.dirname(os.path.abspath(__file__))

class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)
    
    def log_message(self, format, *args):
        print(f"\033[94m[Athena]\033[0m {args[0]}")

def main():
    os.chdir(DIRECTORY)
    
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        url = f"http://localhost:{PORT}/athena.html"
        print("\n" + "="*60)
        print("🏛️  ATHENA - Your AI Assistant is starting...")
        print("="*60)
        print(f"\n📍 Local URL: {url}")
        print(f"🌐 Open in browser: {url}")
        print("\n💡 Press Ctrl+C to stop Athena")
        print("="*60 + "\n")
        
        # Try to open browser automatically
        try:
            webbrowser.open(url)
            print("✅ Browser opened automatically")
        except:
            print("⚠️  Please open the URL manually in your browser")
        
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n\n👋 Athena is shutting down. Goodbye!")
            sys.exit(0)

if __name__ == "__main__":
    main()
