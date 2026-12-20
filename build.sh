#!/bin/sh
# Copies the guides in and adds an "All guides" link at the top of each.
set -e
SRC=${1:-/mnt/project-files/electrical}
BAR='<a href="../" style="position:fixed;top:10px;right:10px;z-index:9999;font:500 13px/1 system-ui,sans-serif;padding:8px 12px;border-radius:999px;background:#17191c;color:#fff;text-decoration:none;box-shadow:0 2px 6px rgba(0,0,0,.25)">← All LIS guides</a>'
for pair in "sld-explainer:dbc" "sld-explainer-bw:bw" "sld-explainer-veerlapalem-ii:veerlapalem-ii"; do
  from=${pair%%:*}; to=${pair##*:}
  sed "0,/<body>/s|<body>|<body>\n$BAR|" "$SRC/$from/index.html" > "$to/index.html"
done
