#!/usr/bin/env python3
"""Extract every command block of the LFS book (NOCHUNKS html) into JSON.

Usage: python3 -I scripts/book_extract.py book/LFS-BOOK-13.1-NOCHUNKS.html out.json
Only <pre class="userinput"> and <pre class="root"> blocks are taken: that is what the book asks to type.
"""
import html
import json
import re
import sys
from html.parser import HTMLParser


class Book(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.sections = []
        self.cur = None
        self.in_h = 0
        self.h_text = []
        self.h_id = None
        self.pending_id = None
        self.in_pre = 0
        self.pre_text = []
        self.depth_kbd = 0

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag == 'div' and a.get('class') in ('sect1', 'wrap', 'chapter', 'part', 'preface', 'appendix'):
            pass
        if tag in ('h1', 'h2', 'h3') and 'sect1' in (a.get('class') or '') + ' ' or \
           (tag in ('h1', 'h2') and a.get('class') in ('chapter', 'sect1', 'title')):
            self.in_h = 1
            self.h_text = []
            self.h_id = None
        if tag == 'a' and self.in_h and a.get('id'):
            self.h_id = a['id']
        if tag == 'pre' and (a.get('class') or '') in ('userinput', 'root'):
            self.in_pre = 1
            self.pre_text = []
        if self.in_pre and tag == 'kbd':
            self.depth_kbd += 1

    def handle_endtag(self, tag):
        if self.in_h and tag in ('h1', 'h2', 'h3'):
            self.in_h = 0
            title = re.sub(r'\s+', ' ', ''.join(self.h_text)).strip()
            self.cur = {'id': self.h_id, 'title': title, 'blocks': []}
            self.sections.append(self.cur)
        if tag == 'pre' and self.in_pre:
            self.in_pre = 0
            text = ''.join(self.pre_text)
            if self.cur is not None and text.strip():
                self.cur['blocks'].append(text)
        if self.in_pre and tag == 'kbd':
            self.depth_kbd -= 1

    def handle_data(self, data):
        if self.in_h:
            self.h_text.append(data)
        if self.in_pre:
            self.pre_text.append(data)


def main():
    src, out = sys.argv[1], sys.argv[2]
    p = Book()
    p.feed(open(src, encoding='utf-8').read())
    secs = [s for s in p.sections if s['blocks']]
    json.dump(secs, open(out, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(len(p.sections), 'headings,', len(secs), 'with commands,',
          sum(len(s['blocks']) for s in secs), 'blocks')


main()
