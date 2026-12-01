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
    with the part of the page it is in (installation, configuration, ...) and the text before it;
  - the paragraphs of "Command Explanations" that start with switches or commands: each of them
    with its kind in the book's markup ("parameter" and "command" are in the book's commands,
    "option" is for the reader to add), the text after them, and the pages that text links to.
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
    # The extra files start at the heading "Additional Downloads"; on the page libnl, at "Optional Download".
    extra_from = min((i for i in (pkg_html.find('Additional Downloads'), pkg_html.find('Optional Download')) if i >= 0),
                     default=-1)
    out = []
    for m in re.finditer(r'<li class="listitem">(.*?)</li>', pkg_html, re.S):
        item = m[1]
        t = text_of(item)
        link = re.search(r'href=\s*"([^"]+)"', item)
        extra = 0 <= extra_from < m.start()
        md5 = re.match(r'(?:Download MD5 sum|Patch md5sum): ([0-9a-f]{32})', t, re.I)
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
        elif extra and re.match(r'Download:', t):
            kind = 'extra'  # such as "GObject Introspection (Recommended)" on the GLib page
        elif extra and re.match(r'(Required|Recommended|Optional) (patch|download|file)', t, re.I):
            # the words after these two, if any, say what it is for: "Recommended patch to
            # include animated png functionality in libpng (required to use ...)"; "Recommended
            # file:" on the page alsa-lib
            kind = re.match(r'\w+ \w+', t)[0].lower()
        if kind:
            url = link[1]
            out.append({'kind': kind, 'url': url, 'file': url.rstrip('/').rsplit('/', 1)[-1]})
    return out


def links_outside_parens(fragment):
    """Ids of the pages a fragment links to, leaving out links inside parentheses: those are
    notes, such as "(required for building LibreOffice)". A new paragraph or list item starts
    again outside any parentheses. Also the ids among them whose note right after the link
    says "runtime", as in "Polkit-127 (runtime)"."""
    ids, runtime, depth = [], [], 0
    in_link = after = note = None  # the link being read, the link just read, its note
    for tok in re.finditer(r'<[^>]+>|[^<]+', fragment):
        s = tok[0]
        if s.startswith('<'):
            if re.match(r'<(p|li)\b', s):
                depth, in_link, after, note = 0, None, None, None
            m = re.match(r'<a\b[^>]*href=\s*"#([^"]+)"', s)
            if m and depth == 0:
                ids.append(m[1])
                in_link, after = m[1], None
            elif s.startswith('</a') and in_link:
                in_link, after = None, in_link
            continue
        if in_link:
            continue  # the text of the link itself
        for ch in html.unescape(s):
            if ch == '(':
                depth += 1
                if depth == 1 and after:
                    note = ''
                    continue
            elif ch == ')':
                depth = max(0, depth - 1)
                if depth == 0 and note is not None:
                    if 'runtime' in note.lower():
                        runtime.append(after)
                    after = note = None
                    continue
            if note is not None:
                note += ch
            elif after and depth == 0 and not ch.isspace():
                after = None  # something else follows the link: no note
    return ids, runtime


def without_notes(fragment):
    """The fragment without its notes (<div class="admon ...">). The book marks some sentences
    in notes with the same classes as dependencies, such as "Shadow and Systemd must be
    reinstalled after installing Linux PAM": those are instructions, not dependencies."""
    out, pos = [], 0
    for m in re.finditer(r'<div class="admon\b[^"]*">', fragment):
        if m.start() < pos:
            continue  # inside a note already removed
        out.append(fragment[pos:m.start()])
        depth, i = 0, m.start()
        for t in re.finditer(r'<div\b|</div>', fragment[m.start():]):
            depth += 1 if t[0] == '<div' else -1
            if depth == 0:
                i = m.start() + t.end()
                break
        pos = i
    out.append(fragment[pos:])
    return ''.join(out)


def deps(pkg_html, page_of):
    """Dependencies by kind. 'runtime' lists the ids under a heading such as
    "Recommended (runtime)": those are needed only when the program runs.
    A kind's paragraph may hold a list: the book then prints the list between two empty
    paragraphs of that kind, <p class="recommended"></p>."""
    pkg_html = without_notes(pkg_html)
    out = {}
    for kind in ('required', 'recommended', 'optional'):
        ids, runtime, texts = [], [], []
        marks = list(re.finditer(r'<p class="%s">(.*?)</p>' % kind, pkg_html, re.S))
        i = 0
        while i < len(marks):
            m = marks[i]
            body, end = m[1], m.end()
            if not body.strip() and i + 1 < len(marks) and not marks[i + 1][1].strip():
                body = pkg_html[m.end():marks[i + 1].start()]  # a list between two empty marks
                i += 1
            i += 1
            # a link may point into a page (a part of it, such as "xorg-env"): count the page
            links, at_runtime = links_outside_parens(body)
            found = [page_of.get(a, a) for a in links]
            heads = re.findall(r'<h5>(.*?)</h5>', pkg_html[:m.start()], re.S)
            head = text_of(heads[-1]) if heads else kind
            ids += found
            if 'runtime' in head.lower():
                runtime += found
            else:
                runtime += [page_of.get(a, a) for a in at_runtime]
            texts.append(f'{head}: {text_of(body)}')
        if texts:
            out[kind] = {'ids': ids, 'runtime': runtime, 'text': ' | '.join(texts)}
    return out


# The switches a paragraph of "Command Explanations" starts with, as the book marks them up:
# <em class="parameter"><code>-D docs=false</code></em> is in the book's commands, <code class="option">
# -D ENABLE_QT6=OFF</code> is for the reader to add, <span class="command"><strong>export ...</strong>
# </span> is a command of the page. Several may come in a row: "--without-lvm --without-lvm_dbus".
LEAD = re.compile(r'[\s,]*(?:(?:and|or)\s+)?(?:'
                  r'<em class=\s*"parameter">\s*<code[^>]*>(?P<parameter>.*?)</code>\s*</em>|'
                  r'<code class=\s*"option">(?P<option>.*?)</code>|'
                  r'<span class=\s*"command">\s*<strong>(?P<command>.*?)</strong>\s*</span>)', re.S)


def explanations(part, page_of):
    """The paragraphs of a "Command Explanations" part that start with switches or commands."""
    out = []
    for p in re.finditer(r'<p>(.*?)</p>', part, re.S):
        rest, switches = p[1], []
        while m := LEAD.match(rest):
            kind = m.lastgroup
            switches.append({'kind': kind, 'text': text_of(m[kind])})
            rest = rest[m.end():]
        if switches:
            out.append({'switches': switches, 'text': text_of(rest).lstrip(':').strip(),
                        'links': [page_of.get(a, a) for a in re.findall(r'href=\s*"#([^"]+)"', rest)]})
    return out


def kernel_config(body):
    """Kernel options from the page's "Kernel Configuration" part, in page order, each with the
    book's mark: [*] built in, <*/M> built in or a module, < /*/M> and [ /*] up to you, [ ] off,
    -*- and {*/M} switched on by other options, (text) a value.
    The book draws them as the menu of 'make menuconfig'; the option's name ends the line, and a
    long line goes on in the next one, which starts with '...'. Lines starting with '#' are
    comments."""
    # A page of one package has it under a heading h3; a package that is a part of a page,
    # such as libevdev on "Xorg Input Drivers", under h4.
    for h in re.finditer(r'<(h[34])[^>]*>(.*?)</\1>', body, re.S):
        if text_of(h[2]) == 'Kernel Configuration':
            break
    else:
        return []
    # It ends at the next heading of the page. A note inside it has a heading too, without a class:
    # on the page LVM2 the options come after such a note.
    nxt = re.compile(r'<h[34] class=').search(body, h.end())
    part = body[h.end():nxt.start() if nxt else len(body)]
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
    # Pages: chapter and section titles (h1, h2). A page may hold several packages, such as
    # "Python Modules" or "Xorg Input Drivers": each is a part with its own heading (h3) and
    # package box, and is kept as a page of its own.
    heads = sorted(list(re.finditer(r'<(h[12]) class="title"[^>]*>\s*<a id="([^"]+)"[^>]*></a>(.*?)</\1>', t, re.S)) +
                   list(re.finditer(r'<(h3) class="sect2">\s*<a id="([^"]+)"[^>]*></a>((?:(?!</h3>).)*)</h3>(?=\s*<div class="package")',
                                    t, re.S)),
                   key=lambda h: h.start())
    ranges = []
    for n, h in enumerate(heads):
        end = heads[n + 1].start() if n + 1 < len(heads) else len(t)
        ranges.append((h, h.end(), end))
    # Every anchor inside a page, so that a link to a part of a page counts as a link to the page.
    page_of = {}
    for h, start, end in ranges:
        page_of[h[2]] = h[2]
        for a in re.finditer(r'\bid="([^"]+)"', t[start:end]):
            page_of.setdefault(a[1], h[2])
    sections = []
    chapter = None
    for h, start, end in ranges:
        body = t[start:end]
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
            sec['deps'] = deps(pkg_html, page_of)
        kernel = kernel_config(body)
        if kernel:
            sec['kernel'] = kernel
        expl = []
        for i, (pos, name) in enumerate(parts):
            if name == 'commands':
                expl += explanations(body[pos:parts[i + 1][0] if i + 1 < len(parts) else len(body)], page_of)
        if expl:
            sec['explanations'] = expl
        if blocks or pkg_html:
            sections.append(sec)
    json.dump(sections, open(dst, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(len(heads), 'headings,', len(sections), 'kept,',
          sum(1 for s in sections if s.get('downloads')), 'with downloads,',
          sum(len(s['blocks']) for s in sections), 'blocks,',
          sum(len(s.get('explanations', [])) for s in sections), 'explanations of switches')

main()
