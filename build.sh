#!/bin/sh
# Makes index.html (the file to host) from page.html (the file to edit).
cd "$(dirname "$0")" || exit 1
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n<meta name="description" content="Accounting and bookkeeping for small businesses and nonprofits. Based in Maryland, working remotely across the United States.">\n<style>img{max-width:100%%}body{margin:0}[hidden]{display:none!important}</style>\n'
  sed -n '1,/^<\/style>/p' page.html
  printf '</head>\n<body>\n'
  sed '1,/^<\/style>/d' page.html
  printf '</body>\n</html>\n'
} > index.html
sed -i '/claude:viewport/d' index.html
