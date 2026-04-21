#!/bin/bash

# Athena Installation Script
echo "🏛️  Installing Athena - Your AI Assistant..."

# Check if Python is available
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
else
    echo "❌ Python is required but not installed."
    exit 1
fi

echo "✅ Found Python: $PYTHON_CMD"

# Get the directory of this script
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ATHENA_FILE="$SCRIPT_DIR/athena.html"

# Check if athena.html exists
if [ ! -f "$ATHENA_FILE" ]; then
    echo "❌ athena.html not found in $SCRIPT_DIR"
    exit 1
fi

echo "✅ Found Athena application"

# Create a simple Python web server script
cat > "$SCRIPT_DIR/start_athena.py" << 'PYTHON_EOF'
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
PYTHON_EOF

chmod +x "$SCRIPT_DIR/start_athena.py"

echo ""
echo "✅ Installation complete!"
echo ""
echo "=========================================="
echo "🏛️  ATHENA - Your AI Assistant"
echo "=========================================="
echo ""
echo "To start Athena, run:"
echo "  ./start_athena.py"
echo ""
echo "Or with Python directly:"
echo "  python3 start_athena.py"
echo ""
echo "Then open your browser to:"
echo "  http://localhost:8080/athena.html"
echo ""
echo "=========================================="
echo ""

# Ask if user wants to start now
read -p "Do you want to start Athena now? (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Starting Athena..."
    $PYTHON_CMD "$SCRIPT_DIR/start_athena.py"
fi
