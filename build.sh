#!/bin/sh
# Copies the guides in and adds the shared site bar at the top of each.
set -e
SRC=${1:-/mnt/project-files/electrical}
for pair in "sld-explainer:dbc" "sld-explainer-bw:bw" "sld-explainer-veerlapalem-ii:veerlapalem-ii"; do
  from=${pair%%:*}; to=${pair##*:}
  python3 - "$SRC/$from/index.html" "$to/index.html" "$to" <<'PY'
import sys
src,dst,cur=sys.argv[1:]
links=[("dbc","DBC"),("bw","BW"),("veerlapalem-ii","Veerlapalem-II")]
items="".join(f'<a href="../{k}/"{" aria-current=\"page\"" if k==cur else ""}>{v}</a>' for k,v in links)
bar=('<style>.lisbar{background:#0e1726;color:#e8edf5;font:500 14px/1 system-ui,-apple-system,"Segoe UI",sans-serif;'
 'display:flex;align-items:center;gap:6px;padding:10px 20px;flex-wrap:wrap}.lisbar .brand{color:#fff;text-decoration:none;'
 'font-weight:700;margin-right:auto;display:flex;align-items:center;gap:8px}.lisbar .brand i{width:10px;height:10px;border-radius:50%;'
 'background:#f5b301;box-shadow:0 0 0 3px rgba(245,179,1,.25)}.lisbar nav{display:flex;gap:4px;flex-wrap:wrap}header.lisbar nav a{background:transparent;font-size:14px;color:#b9c4d4;'
 'text-decoration:none;padding:7px 12px;border-radius:8px}header.lisbar nav a:hover{background:#1c2940;color:#fff}'
 'header.lisbar nav a[aria-current]{background:#f5b301;color:#0e1726}</style>'
 f'<header class="lisbar"><a class="brand" href="../"><i></i>LIS Panel Guides</a><nav aria-label="Schemes">{items}</nav></header>')
s=open(src,encoding="utf-8").read()
THEME=False  # set True to load ../theme.css (the restyle madhu did not like)
if THEME: s=s.replace("</head>",'<link rel="stylesheet" href="../theme.css">\n</head>',1)
s=s.replace("<body>","<body>\n"+bar,1)
open(dst,"w",encoding="utf-8").write(s)
PY
done
