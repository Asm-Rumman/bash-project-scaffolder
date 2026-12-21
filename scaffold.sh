#!/usr/bin/env bash
# Create a starter project folder for Python, Node.js or a plain web page.
# Usage: ./scaffold.sh TYPE NAME [DEST_DIR]
#   TYPE      python | node | web
#   NAME      project name (letters, digits, dash, underscore)
#   DEST_DIR  where to create it (default: current directory)
set -euo pipefail

usage() {
  echo "Usage: $0 python|node|web NAME [DEST_DIR]" >&2
  exit 1
}

[ $# -ge 2 ] || usage
type="$1"
name="$2"
dest="${3:-.}"

case "$name" in
  ''|*[!A-Za-z0-9_-]*) echo "Invalid name: use only letters, digits, - and _" >&2; exit 1 ;;
esac
case "$type" in
  python|node|web) ;;
  *) echo "Unknown type: $type" >&2; usage ;;
esac

target="$dest/$name"
if [ -e "$target" ]; then
  echo "Refusing to overwrite existing path: $target" >&2
  exit 1
fi
mkdir -p "$target"

write_gitignore() {
  case "$type" in
    python) printf '__pycache__/\n*.pyc\n.venv/\n.pytest_cache/\n' ;;
    node)   printf 'node_modules/\n.env\ndist/\n' ;;
    web)    printf '.DS_Store\n' ;;
  esac
}

case "$type" in
  python)
    mkdir -p "$target/src" "$target/tests"
    printf 'def main():\n    print("Hello from %s")\n\n\nif __name__ == "__main__":\n    main()\n' "$name" > "$target/src/main.py"
    printf 'def test_placeholder():\n    assert True\n' > "$target/tests/test_main.py"
    ;;
  node)
    mkdir -p "$target/src"
    printf 'console.log("Hello from %s");\n' "$name" > "$target/src/index.js"
    printf '{\n  "name": "%s",\n  "version": "0.1.0",\n  "main": "src/index.js",\n  "scripts": { "start": "node src/index.js" }\n}\n' "$name" > "$target/package.json"
    ;;
  web)
    printf '<!DOCTYPE html>\n<html lang="en">\n<head>\n  <meta charset="UTF-8">\n  <title>%s</title>\n  <link rel="stylesheet" href="style.css">\n</head>\n<body>\n  <h1>%s</h1>\n  <script src="script.js"></script>\n</body>\n</html>\n' "$name" "$name" > "$target/index.html"
    printf 'body { font-family: system-ui, sans-serif; margin: 2rem; }\n' > "$target/style.css"
    printf 'console.log("ready");\n' > "$target/script.js"
    ;;
esac

printf '# %s\n\nDescribe the project here.\n' "$name" > "$target/README.md"
write_gitignore > "$target/.gitignore"

echo "Created $type project at $target:"
(cd "$target" && find . -type f | sort | sed 's|^\./|  |')
