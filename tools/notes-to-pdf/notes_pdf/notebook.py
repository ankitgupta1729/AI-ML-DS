"""Turn a Jupyter notebook into Markdown the rest of the builder already understands.

The notebook itself is only read. Markdown cells are kept as written, code cells become
fenced ``python`` blocks, and outputs are kept the way a reader saw them: text output as a
plain block (long output trimmed), figures as images. Embedded figures are written to the
build cache, keyed by content, so the course folder is never touched.

Returns the path of a generated ``.md`` file plus the notebook's title (its first ``#``
heading, else a tidied file name).
"""
from __future__ import annotations

import base64
import hashlib
import json
import os
import re
import unicodedata

MAX_OUT_LINES = 30          # text output kept per cell
MAX_OUT_CHARS = 4000
MAX_CODE_LINES = 150        # very long cells (pasted data, generated code) are cut
# terminal escapes (colours, cursor moves, OSC titles) and other control characters
ANSI = re.compile(r"\x1b(?:\[[0-?]*[ -/]*[@-~]|\][^\x07\x1b]*(?:\x07|\x1b\\)|[@-Z\\-_])|[\x00-\x08\x0b-\x1f\x7f]")
# reprs that stand in for something the notebook did not save (interactive plots, widgets)
PLACEHOLDER = re.compile(r"^\s*(<IPython\.core\.display\.\w+ object>|<Figure size [^>]*>|"
                         r"<matplotlib\.\w+(\.\w+)* (object )?at 0x[0-9a-f]+>|<Axes: ?>)\s*$")
H1 = re.compile(r"^\s{0,3}#\s+(.+?)\s*#*\s*$")
ATTACH = re.compile(r"\]\(\s*<?attachment:([^)>\s]+)>?\s*\)")
HTML_IMG = re.compile(r"""<img\b[^>]*?\bsrc\s*=\s*["']([^"']+)["'][^>]*>""", re.I)


def _text(v) -> str:
    return "".join(v) if isinstance(v, list) else (v or "")


def _fence(body: str, lang: str = "") -> str:
    body = "\n".join(ln.rstrip() for ln in body.split("\n"))
    ticks = "```"
    while ticks in body:
        ticks += "`"
    return f"{ticks}{lang}\n{body.rstrip()}\n{ticks}"


# ipython-sql status lines ("* sqlite:///practice.db", "Done.", "3 rows affected.") say nothing in print
# progress bars (tqdm, Keras, downloads): "config.json: 100%|██████| 570/570 [00:00<00:00, 1.2MB/s]"
PROGRESS = re.compile(r"\d{1,3}%\|[^|]*\||\d+/\d+ \[[\d:<]+|\[=*>?\.*\] - |\d+(?:\.\d+)?\s?[kMG]?B/s\]"
                      r"|[━─]{8,}|\beta \d+:\d\d:\d\d")
SQL_STATUS = re.compile(r"^\s*(?:\*\s+\S+://\S*|Done\.|\d+ rows? affected\.)\s*$")


def _trim(text: str, max_lines: int, max_chars: int) -> str:
    # huge outputs (dumped arrays, logs): look only at what could be shown
    text = text[:max_chars * 4].replace("\r\n", "\n")
    # progress bars redraw with \r: keep each line's last state
    lines = [ANSI.sub("", line.rsplit("\r", 1)[-1]) for line in text.rstrip("\n").split("\n")]
    # progress bars go, but a Keras line that reports loss/accuracy is a result worth keeping
    lines = [ln for ln in lines if not SQL_STATUS.match(ln)
             and not (PROGRESS.search(ln) and not re.search(r"loss|acc|val_|mae|mse|auc", ln))]
    if not any(ln.strip() for ln in lines):
        return ""
    cut = False
    if len(lines) > max_lines:
        lines = lines[:max_lines]
        cut = True
    out = "\n".join(lines)
    if len(out) > max_chars:
        out = out[:max_chars].rsplit("\n", 1)[0] or out[:max_chars]
        cut = True
    return out + ("\n… (output trimmed)" if cut else "")


def tidy_name(path: str) -> str:
    stem = os.path.splitext(os.path.basename(path))[0]
    stem = re.sub(r"[_\-]+", " ", stem).strip()
    return stem[:1].upper() + stem[1:] if stem else os.path.basename(path)


# "Chapter_2_Python_Basics", "APPENDIX_A _Advanced_NumPy", "Task_2.2.a_…", "1.1_What_Is…", "02_01_vae…"
NAMED = re.compile(r"^(chapter|chater|appendix|lesson|lecture|module|part|task|week|unit|tutorial)[ _.-]*"
                   r"([0-9]+(?:\.[0-9]+)*(?:\.?[a-z])?|[a-z])(?![a-z])[ _.-]*(.*)$", re.I)
TRAILING = re.compile(r"^(.+?)[ _-]+(tutorial|task|lesson|lecture|part|chapter|week)[ _-]*([0-9]+)$", re.I)
NUMBERED = re.compile(r"^([0-9]+(?:[._][0-9]+)*[a-z]?)[ _.-]+(.*)$", re.I)


GENERIC_TITLE = re.compile(r"^(chapter|chater|section|part|lesson|lecture|module|week|unit|notebook|tutorial)"
                           r"\s*[:.\-]?\s*[0-9ivx]+\s*[:.]?\s*$", re.I)


def name_parts(path: str) -> tuple[str, str, str]:
    """(kicker, number, title) from a notebook's file name; kicker is "" when the name has no number."""
    stem = os.path.splitext(os.path.basename(path))[0].strip()
    m = NAMED.match(stem)
    if m and not m.group(3).strip(" _.-"):  # "Chapter_2": no title beyond the number
        return "", "", tidy_name(stem)
    m = m or TRAILING.match(stem)
    if m and m.re is TRAILING:  # "pyspark_tutorial_1" -> Tutorial 1 · Pyspark
        return m.group(2).capitalize(), m.group(3), tidy_name(m.group(1))
    if m:
        word = {"chater": "Chapter"}.get(m.group(1).lower(), m.group(1).capitalize())
        rest = re.sub(r"^section[ _.-]+", "", m.group(3) or "", flags=re.I)  # "Chapter1_Section_Debugging…"
        return word, m.group(2).upper() if len(m.group(2)) == 1 and m.group(2).isalpha() else m.group(2), \
            tidy_name(rest or stem)
    m = NUMBERED.match(stem)
    if m:
        num = re.sub(r"_", ".", m.group(1)).lstrip("0") or "0"
        num = ".".join(p.lstrip("0") or "0" for p in num.split(".")) if "." in num else num
        return "Notebook", num, tidy_name(m.group(2))
    return "", "", tidy_name(stem)


# notebook cells that only install or download things: their output is progress noise
SETUP_CELL = re.compile(r"^\s*[!%]\s*(pip3?|conda|mamba|uv|apt(-get)?|brew|wget|curl|git|unzip|tar|gdown|nvidia-smi)\b")


MAX_TABLE_ROWS = 15
MAX_TABLE_COLS = 9
TABLE = re.compile(r"<table\b.*?</table>", re.S | re.I)


def dataframe_table(html_text: str) -> str:
    """A pandas DataFrame's HTML as a plain, print-sized table, or "" when it would not fit a page."""
    m = TABLE.search(html_text or "")
    if not m or "dataframe" not in m.group(0):
        return ""
    t = m.group(0)
    t = re.sub(r"<(/?)(table|thead|tbody|tr|th|td)\b[^>]*>", lambda mm: f"<{mm.group(1)}{mm.group(2)}>", t, flags=re.I)
    t = re.sub(r"<(?!/?(table|thead|tbody|tr|th|td)\b)[^>]+>", "", t, flags=re.I)  # no styles, links or scripts
    rows = re.findall(r"<tr>.*?</tr>", t, re.S)
    if not rows:
        return ""
    ncols = max(len(re.findall(r"<t[hd]>", r)) for r in rows)
    if ncols > MAX_TABLE_COLS:
        return ""
    head = re.search(r"<thead>.*?</thead>", t, re.S)
    body = re.search(r"<tbody>(.*?)</tbody>", t, re.S)
    body_rows = re.findall(r"<tr>.*?</tr>", body.group(1), re.S) if body else rows
    more = len(body_rows) - MAX_TABLE_ROWS
    if more > 0:
        body_rows = body_rows[:MAX_TABLE_ROWS] + [f'<tr><td colspan="{ncols}">… {more} more rows</td></tr>']
    html_out = ('<table class="df">' + (head.group(0) if head else "") + "<tbody>" + "".join(body_rows)
                + "</tbody></table>")
    return re.sub(r"\s*\n\s*", " ", html_out)  # one line, so Markdown keeps it as a single HTML block


def _save(data: bytes, ext: str, out_dir: str) -> str:
    key = hashlib.sha1(data).hexdigest()
    p = os.path.join(out_dir, f"{key}.{ext}")
    if not os.path.exists(p):
        with open(p, "wb") as f:
            f.write(data)
    return p


def convert(nb_path: str, cache_dir: str) -> tuple[str, str, str, str]:
    """Write the Markdown version of ``nb_path`` into ``cache_dir``.

    Returns (md path, title, kicker, number): the title is the notebook's first ``#`` heading, else
    the tidied file name; kicker and number ("Chapter", "2") come from the file name, if it has one.
    """
    img_dir = os.path.join(cache_dir, "nb-images")
    os.makedirs(img_dir, exist_ok=True)
    with open(nb_path, encoding="utf-8") as f:
        nb = json.load(f)
    base = os.path.dirname(os.path.abspath(nb_path))
    cells = nb.get("cells") or [c for ws in nb.get("worksheets", []) for c in ws.get("cells", [])]
    lang = ((nb.get("metadata") or {}).get("language_info") or {}).get("name") or "python"
    title = ""
    parts: list[str] = []

    def local_img(ref: str) -> str:
        ref = ref.strip()
        if re.match(r"^[a-z]+://", ref) or ref.startswith("data:"):
            return ""
        p = os.path.normpath(os.path.join(base, ref.replace("%20", " ")))
        return p if os.path.isfile(p) else ""

    for cell in cells:
        kind = cell.get("cell_type")
        src = _text(cell.get("source") or cell.get("input")).replace("\r\n", "\n")
        if kind == "markdown":
            if not src.strip():
                continue
            if not title:
                m = next((H1.match(line) for line in src.split("\n") if H1.match(line)), None)
                if m:
                    title = re.sub(r"<[^>]+>|[*_`]", "", m.group(1)).strip()
                    src = src.replace(m.group(0), "", 1)
            # pasted images live in the cell's attachments
            for name, mimes in (cell.get("attachments") or {}).items():
                for mime, data in (mimes or {}).items():
                    if mime.startswith("image/") and "svg" not in mime:
                        p = _save(base64.b64decode(data), mime.split("/")[1].replace("jpeg", "jpg"), img_dir)
                        src = src.replace(f"attachment:{name}", p)
                        break
            # <img src="…"> to a local file → Markdown image; remote ones are dropped
            def html_img(m):
                p = local_img(m.group(1))
                return f"\n\n![]({p})\n\n" if p else ""
            src = HTML_IMG.sub(html_img, src)
            src = ATTACH.sub("]()", src)
            # relative image links → absolute, so the parser finds them from the cache
            src = re.sub(r"(!\s?\[[^\]]*\]\(\s*<?)([^)>\s]+)",
                         lambda m: m.group(1) + (local_img(m.group(2)) or m.group(2)), src)
            parts.append(src.strip())
        elif kind == "code":
            if src.strip():
                lines = src.rstrip().split("\n")
                if len(lines) > MAX_CODE_LINES:
                    lines = lines[:MAX_CODE_LINES] + [f"# … ({len(src.splitlines()) - MAX_CODE_LINES} more lines)"]
                parts.append(_fence("\n".join(lines), lang))
            code_lines = [line for line in src.split("\n") if line.strip()]
            setup_only = bool(code_lines) and all(SETUP_CELL.match(line) for line in code_lines)
            for out in [] if setup_only else (cell.get("outputs") or []):
                ot = out.get("output_type")
                if ot == "stream":
                    t = _trim(_text(out.get("text")), MAX_OUT_LINES, MAX_OUT_CHARS)
                    if t.strip():
                        parts.append(_fence(t, "output"))
                elif ot in ("execute_result", "display_data", "pyout"):
                    data = out.get("data") or out
                    img = next((m for m in ("image/png", "image/jpeg", "png", "jpeg") if m in data), None)
                    if img:
                        raw = base64.b64decode(_text(data[img]))
                        p = _save(raw, "png" if "png" in img else "jpg", img_dir)
                        parts.append(f"![]({p})")
                    elif dataframe_table(_text(data.get("text/html"))):
                        parts.append(dataframe_table(_text(data["text/html"])))
                    elif "text/markdown" in data:
                        parts.append(_text(data["text/markdown"]).strip())
                    elif "text/plain" in data or "text" in data:
                        t = _trim(_text(data.get("text/plain") or data.get("text")), MAX_OUT_LINES, MAX_OUT_CHARS)
                        if t.strip() and not PLACEHOLDER.match(t):
                            parts.append(_fence(t, "output"))
                elif ot in ("error", "pyerr"):
                    ename, evalue = out.get("ename", "Error"), ANSI.sub("", out.get("evalue", ""))
                    parts.append(_fence(f"{ename}: {evalue}"[:600], "output"))
        elif kind == "raw" and src.strip():
            parts.append(_fence(src, "output"))
    kicker, num, name_title = name_parts(nb_path)
    if not kicker:  # "Chapter04/Bias_and_variance_diagnosis.ipynb": the chapter is the folder
        fm = re.match(r"^(chapter|chater|part|module|week|lesson|unit|section)[ _.-]*0*(\d+)$",
                      os.path.basename(os.path.dirname(nb_path)), re.I)
        if fm:
            kicker, num = {"chater": "Chapter"}.get(fm.group(1).lower(), fm.group(1).capitalize()), fm.group(2)
    # "# Chapter 1" / "# Chapter: 4" says less than the file name ("Chapter1_Logging")
    if title and GENERIC_TITLE.match(title):
        title = ""
    title = title or name_title
    key = hashlib.sha1(os.path.abspath(nb_path).encode()).hexdigest()[:12]
    md = os.path.join(cache_dir, f"{key}-{re.sub(r'[^A-Za-z0-9]+', '-', tidy_name(nb_path))[:60]}.md")
    with open(md, "w", encoding="utf-8") as f:
        f.write(plain_letters("\n\n".join(parts)) + "\n")
    return md, title, kicker, num


# 𝑡, 𝛼, 𝐵 … (Mathematical Alphanumeric Symbols, pasted from web pages) are in none of the bundled fonts
MATH_ALNUM = re.compile("[\U0001D400-\U0001D7FF]")


# C0/C1 control characters (stray escapes, mis-decoded bytes) print as boxes from a fallback font
CONTROL = re.compile("[\x00-\x08\x0b\x0c\x0e-\x1f\x7f-\x9f\ufffd]")


def plain_letters(text: str) -> str:
    text = CONTROL.sub("", text)
    return MATH_ALNUM.sub(lambda m: unicodedata.normalize("NFKC", m.group(0)), text)


TEXT_SPECIAL = re.compile(r"([\\`*_\[\]<>#|~])")
# a line of code in a plain-text note: shell commands, Dockerfile instructions, SQL, Python
CODE_LINE = re.compile(
    r"^\s*(?:\$\s+\S|>>>\s"
    r"|(?:sudo|git|mkdir|cd|code|ls|pip3?|python3?|uv|conda|docker|docker-compose|curl|wget|npm|npx|apt(?:-get)?|"
    r"brew|export|source|touch|cat|echo|kubectl|gcloud|az|aws|mlflow|jupyter|streamlit|uvicorn|go|cargo|chmod|"
    r"chown|cp|mv|rm|tar|unzip|ssh|scp|crontab|systemctl|airflow|spark-submit|hdfs|psql|mysql|sqlite3)\b(?:\s|$)"
    r"|(?:FROM|RUN|COPY|WORKDIR|CMD|ENTRYPOINT|ENV|EXPOSE|ARG|ADD|LABEL|USER|VOLUME)\s+\S"
    r"|(?:SELECT|INSERT|UPDATE|DELETE|CREATE|ALTER|DROP|WITH|FROM|WHERE|GROUP\s+BY|ORDER\s+BY|HAVING|JOIN|"
    r"LEFT\s+JOIN|INNER\s+JOIN|UNION|VALUES|SET|LIMIT|BEGIN|COMMIT|USE|TRUNCATE|EXEC|DECLARE)\b(?!\s+(?:is|are|the|a|an)\b)"
    r"|import\s+\w|from\s+[\w.]+\s+import\s|def\s+\w+\(|class\s+\w+[(:]|return\b|print\(|"
    r"for\s+\w+(?:\s*,\s*\w+)*\s+in\s.+:$|if\s.+:$|elif\s.+:$|else:$|try:$|except\b.*:$|with\s.+:$|while\s.+:$|"
    r"@\w+|[\w.\[\]'\"]+\s*(?:[+\-*/]?=)(?![=>])\s*[\w\[('\"{-]|\w+(?:\.\w+)*\(.*\)\s*;?$|[{}\])]+;?$|#\s?\w)"
)
# columns lined up with runs of spaces or tabs (a table or DataFrame typed into the note)
TABLE_LINE = re.compile(r"\S(?: {2,}|\t+)\S")
PROSE = re.compile(r"[a-z][a-z,;'’]+ (?:[a-z,;'’]+ ){5,}[a-z]+")  # six or more plain words in a row


def _sentence(line: str) -> bool:
    """Reads as a sentence: many words, ending like one ("… Python invokes __add__.")."""
    words = re.findall(r"[A-Za-z]{2,}", line)
    return len(words) >= 7 and line.rstrip().endswith((".", "?", "!", ":", ","))


def _data_line(line: str) -> bool:
    """Printed data rather than words: "[[ 2, 10],", "-- array([1, 2])", "0.25  0.5" …"""
    t = line.strip()
    letters = sum(c.isalpha() for c in t)
    return len(t) >= 3 and letters / len(t) < 0.3 and any(c.isdigit() or c in "[](){}" for c in t)


def _code_like(line: str) -> bool:
    if PROSE.search(line.split("#")[0]):
        return False
    if _data_line(line):
        return True
    if CODE_LINE.match(line):
        code = line.split(" #")[0]  # a trailing comment may well read like a sentence
        return not _sentence(code) or code.rstrip().endswith((";", ")", ":")) and "(" in code
    return bool(TABLE_LINE.search(line) and len(line) < 140 and not _sentence(line))


def _is_code(chunk: list[str]) -> bool:
    lines = [ln for ln in chunk if ln.strip()]
    if not lines:
        return False
    # continuation of a statement: indented, ends open ("[", ",", "("), or closes one ("])")
    cont = re.compile(r"^\s+\S|[,(\[{\\]\s*$|^\s*[\])}]")
    code = sum(1 for ln in lines if _code_like(ln) or (cont.search(ln) and not _sentence(ln)))
    return code / len(lines) >= 0.6 and not any(_sentence(ln) and len(ln) > 160 for ln in lines)


def _keep_bold(line: str) -> str:
    # **bold** written in a plain note is meant as emphasis: keep it after escaping
    return re.sub(r"\\\*\\\*(\S(?:.*?\S)?)\\\*\\\*", r"**\1**", line)


def _esc(m: re.Match) -> str:
    # brackets as character references: "\\[" would read as the start of TeX display maths
    return {"[": "&#91;", "]": "&#93;"}.get(m.group(1), "\\" + m.group(1))


def _escape_text(line: str) -> str:
    """Escape Markdown in a prose line, leaving $$…$$ TeX alone so it can be typeset."""
    parts = re.split(r"(\$\$.+?\$\$)", line)
    return "".join(p if p.startswith("$$") and p.endswith("$$") and len(p) > 4
                   else _keep_bold(TEXT_SPECIAL.sub(_esc, p)) for p in parts)


def text_to_markdown(txt_path: str, cache_dir: str) -> str:
    """A plain-text note as Markdown that prints as written (``__init__``, ``*args``, ``#`` …).

    Runs of lines that read as code (shell, Dockerfile, SQL, Python) become code blocks; a
    ``` block the author wrote stays one; a numbered line stays a list item rather than
    turning into a section heading.
    """
    os.makedirs(cache_dir, exist_ok=True)
    with open(txt_path, encoding="utf-8", errors="replace") as f:
        lines = [plain_letters(ANSI.sub("", ln)).rstrip() for ln in f.read().replace("\r\n", "\n").split("\n")]
    # blank-line separated chunks; an author's ``` block is one chunk whatever it contains
    chunks, cur, fence = [], [], None
    for ln in lines:
        m = re.match(r"^\s*(`{3,}|~{3,})", ln)
        if fence:
            cur.append(ln)
            if m and m.group(1)[0] == fence[0] and len(m.group(1)) >= len(fence):
                chunks.append(("fenced", cur))
                cur, fence = [], None
            continue
        if m:
            if cur:
                chunks.append(("text", cur))
            cur, fence = [ln], m.group(1)
        elif ln.strip():
            cur.append(ln)
        elif cur:
            chunks.append(("text", cur))
            cur = []
    if cur:
        chunks.append(("fenced" if fence else "text", cur + ([fence] if fence else [])))
    out: list = []  # Markdown strings, or lists of code lines still open for merging
    for kind, chunk in chunks:
        if kind == "fenced":
            ind = min(len(ln) - len(ln.lstrip()) for ln in chunk if ln.strip())
            out.append("\n".join(ln[ind:] for ln in chunk))
            continue
        # split a chunk where it switches between prose and code ("Commands:" then the commands)
        groups: list[tuple[bool, list[str]]] = []
        for ln in chunk:
            is_code = _code_like(ln)
            if groups and (groups[-1][0] == is_code or (not is_code and groups[-1][0] and ln.startswith((" ", "\t")))):
                groups[-1][1].append(ln)
            else:
                groups.append((is_code, [ln]))
        for is_code, grp in groups:
            if is_code and _is_code(grp):
                ind = min(len(ln) - len(ln.lstrip()) for ln in grp)
                body = "\n".join(ln[ind:] for ln in grp)
                if out and isinstance(out[-1], list):  # code split only by blank lines is one block
                    out[-1].append("")
                    out[-1].extend(body.split("\n"))
                else:
                    out.append(body.split("\n"))
            else:
                # four leading spaces would turn a prose line into an indented code block
                text = [_escape_text(re.sub(r"^( {4,}|\t+)", "   ", ln)) for ln in grp]
                # "(113) Operator Overloading": the point's number in bold, so points stand out
                text = [re.sub(r"^\((\d{1,4})\)(\s|$)", r"**(\1)**\2", ln) for ln in text]
                # "2. Commands to initialise a repo:" alone would become a section heading
                if len(text) == 1 and re.match(r"^\s*\d{1,3}\.\s+\S", text[0]):
                    text.append("<!-- -->")
                out.append("\n".join(text))
    key = hashlib.sha1(os.path.abspath(txt_path).encode()).hexdigest()[:12]
    md = os.path.join(cache_dir, f"{key}-{re.sub(r'[^A-Za-z0-9]+', '-', tidy_name(txt_path))[:60]}.md")
    with open(md, "w", encoding="utf-8") as f:
        f.write("\n\n".join(_fence("\n".join(x)) if isinstance(x, list) else x for x in out) + "\n")
    return md
