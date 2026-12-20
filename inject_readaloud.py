"""Adds (or refreshes) the read-aloud player in a guide's index.html."""
import re,sys
snip=open(sys.argv[1],encoding='utf-8').read().strip()
for f in sys.argv[2:]:
    s=open(f,encoding='utf-8').read()
    s=re.sub(r'\n?<!-- read-aloud:start -->.*?<!-- read-aloud:end -->\n?','\n',s,flags=re.S)
    assert s.count('</body>')==1
    s=s.replace('</body>',snip+'\n</body>')
    open(f,'w',encoding='utf-8').write(s)
    print('ok',f)
