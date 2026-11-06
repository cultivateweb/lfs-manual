#!/usr/bin/env python3
"""Print the plain text of given book sections. Usage: book_text.py book.html id [id...]"""
import re
import sys
import html

src = open(sys.argv[1], encoding='utf-8').read()
for sid in sys.argv[2:]:
    m = re.search(r'<a id="%s"[^>]*>' % re.escape(sid), src) or re.search(r'id="%s"' % re.escape(sid), src)
    if not m:
        print('NOT FOUND', sid)
        continue
    start = m.start()
    n = re.compile(r'<h[12] class="(?:sect1|chapter|part|appendix|title)"').search(src, m.end())
    t = src[start:n.start() if n else None]
    t = re.sub(r'<pre[^>]*>', '\n```\n', t)
    t = re.sub(r'</pre>', '\n```\n', t)
    t = re.sub(r'<(?:p|div|h\d|li|dt|dd|tr|table)\b[^>]*>', '\n', t)
    t = re.sub(r'<[^>]+>', '', t)
    t = html.unescape(t)
    t = re.sub(r'^[ \t]+', '', t, flags=re.M)
    t = re.sub(r'[ \t]+\n', '\n', t)
    t = re.sub(r'\n{3,}', '\n\n', t)
    print('=' * 8, sid)
    print(t.strip())
