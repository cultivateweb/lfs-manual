#!/usr/bin/env python3
"""Extract the pages of the BLFS book (systemd edition, NOCHUNKS html) into JSON.

Usage: python3 -I scripts/blfs_extract.py blfs/book/BLFS-BOOK-13.1-systemd-nochunks.html blfs/book.json

For every section the JSON keeps:
  - id, title and chapter;
  - downloads: the package itself and the additional downloads (patches), with MD5 sums where
    the book gives them;
  - dependencies: required / recommended / optional, as the ids of the pages they point to;
  - kernel options from the "Kernel Configuration" part, with the mark the book gives each;
  - every block the book asks to type (<pre class="userinput"> and <pre class="root">), in order,
    with the part of the page it is in (installation, configuration, ...) and the text before it.
"""
import html
import json
import re
import sys

PARTS = ('package', 'installation', 'commands', 'configuration', 'content')


def text_of(fragment):
    """Visible text of an html fragment, whitespace squeezed."""
    s = re.sub(r'<[^>]+>', ' ', fragment)
    return re.sub(r'\s+', ' ', html.unescape(s)).strip()


def pre_text(fragment):
    """A command block exactly as the book prints it: tags removed, entities decoded."""
    return html.unescape(re.sub(r'<[^>]+>', '', fragment))


def downloads(pkg_html):
    """Download links of the 'package' part, in page order, with the MD5 sums that follow them."""
    extra_from = pkg_html.find('Additional Downloads')
    out = []
    for m in re.finditer(r'<li class="listitem">(.*?)</li>', pkg_html, re.S):
        item = m[1]
        t = text_of(item)
        link = re.search(r'href=\s*"([^"]+)"', item)
        extra = 0 <= extra_from < m.start()
        md5 = re.match(r'Download MD5 sum: ([0-9a-f]{32})', t, re.I)
        if md5:
            if out:
                out[-1]['md5'] = md5[1]
            continue
        if not link:
            continue
        kind = None
        if re.match(r'Download \(HTTP\):', t):
            kind = 'extra' if extra else 'main'
        elif re.match(r'Download \(FTP\):', t):
            kind = 'extra-ftp' if extra else 'main-ftp'
        elif extra and re.match(r'(Required|Recommended|Optional) (patch|download)', t, re.I):
            kind = t.split(':')[0].strip().lower()
        if kind:
            url = link[1]
            out.append({'kind': kind, 'url': url, 'file': url.rstrip('/').rsplit('/', 1)[-1]})
    return out


def deps(pkg_html):
    """Dependencies by kind. 'runtime' lists the ids under a heading such as
    "Recommended (runtime)": those are needed only when the program runs."""
    out = {}
    for kind in ('required', 'recommended', 'optional'):
        ids, runtime, texts = [], [], []
        for m in re.finditer(r'<p class="%s">(.*?)</p>' % kind, pkg_html, re.S):
            found = re.findall(r'href=\s*"#([^"]+)"', m[1])
            heads = re.findall(r'<h5>(.*?)</h5>', pkg_html[:m.start()], re.S)
            head = text_of(heads[-1]) if heads else kind
            ids += found
            if 'runtime' in head.lower():
                runtime += found
            texts.append(f'{head}: {text_of(m[1])}')
        if texts:
            out[kind] = {'ids': ids, 'runtime': runtime, 'text': ' | '.join(texts)}
    return out


def kernel_config(body):
    """Kernel options from the page's "Kernel Configuration" part, in page order, each with the
    book's mark: [*] built in, <*/M> built in or a module, < /*/M> and [ /*] up to you, [ ] off,
    -*- and {*/M} switched on by other options, (text) a value.
    The book draws them as the menu of 'make menuconfig'; the option's name ends the line, and a
    long line goes on in the next one, which starts with '...'. Lines starting with '#' are
    comments."""
    for h in re.finditer(r'<h3[^>]*>(.*?)</h3>', body, re.S):
        if text_of(h[1]) == 'Kernel Configuration':
            break
    else:
        return []
    nxt = body.find('<h3', h.end())
    part = body[h.end():nxt if nxt >= 0 else len(body)]
    out = []
    for pre in re.finditer(r'<pre class="screen">(.*?)</pre>', part, re.S):
        mark = None
        for line in pre_text(pre[1]).splitlines():
            if line.lstrip().startswith('#'):
                mark = None
                continue
            m = re.match(r'\s*(\[[ */]*\]|<[ */M]*>|\{[ */M]*\}|-\*-|\([^)]*\))', line)
            name = re.search(r'\[([A-Z0-9_]+)\]\s*$', line)
            if m:
                mark = m[1]
            elif not line.lstrip().startswith('...'):
                mark = None  # a menu, such as "Networking options --->"
            if name:
                if not mark:
                    sys.exit(f'kernel option {name[1]}: no mark in front of it')
                out.append({'name': name[1], 'want': mark})
                mark = None
    return out


def main():
    src, dst = sys.argv[1], sys.argv[2]
    t = open(src, encoding='utf-8').read()
    heads = list(re.finditer(r'<(h[12]) class="title"[^>]*>\s*<a id="([^"]+)"[^>]*></a>(.*?)</\1>', t, re.S))
    sections = []
    chapter = None
    for n, h in enumerate(heads):
        end = heads[n + 1].start() if n + 1 < len(heads) else len(t)
        body = t[h.end():end]
        title = text_of(h[3])
        if re.match(r'Chapter \d+\.', title):
            chapter = title
        parts = [(m.start(), m[1]) for m in re.finditer(r'<div class="(%s)"' % '|'.join(PARTS), body)]
        pkg_html = ''
        for i, (pos, name) in enumerate(parts):
            if name == 'package':
                pkg_html = body[pos:parts[i + 1][0] if i + 1 < len(parts) else len(body)]
                break
        blocks = []
        last = 0
        for m in re.finditer(r'<pre class="(userinput|root)">(.*?)</pre>', body, re.S):
            part = None
            for pos, name in parts:
                if pos < m.start():
                    part = name
            blocks.append({'kind': m[1], 'part': part, 'before': text_of(body[last:m.start()])[-600:],
                           'text': pre_text(m[2])})
            last = m.end()
        sec = {'id': h[2], 'title': title, 'chapter': chapter, 'blocks': blocks}
        if pkg_html:
            sec['downloads'] = downloads(pkg_html)
            sec['deps'] = deps(pkg_html)
        kernel = kernel_config(body)
        if kernel:
            sec['kernel'] = kernel
        if blocks or pkg_html:
            sections.append(sec)
    json.dump(sections, open(dst, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(len(heads), 'headings,', len(sections), 'kept,',
          sum(1 for s in sections if s.get('downloads')), 'with downloads,',
          sum(len(s['blocks']) for s in sections), 'blocks')


main()
