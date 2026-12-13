#!/bin/sh
# Rebuilds the game from src/. Parts are HTML fragments joined in numeric order.
cd "$(dirname "$0")"
cat src/*.html > artifact.html
{ printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n</head>\n<body>\n'; cat artifact.html; printf '\n</body>\n</html>\n'; } > paddock-pass.html
echo "Built paddock-pass.html ($(wc -c < paddock-pass.html | tr -d ' ') bytes) and artifact.html"
