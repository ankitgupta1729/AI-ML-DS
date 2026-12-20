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
    ticks = "```"
    while ticks in body:
        ticks += "`"
    return f"{ticks}{lang}\n{body.rstrip()}\n{ticks}"


def _trim(text: str, max_lines: int, max_chars: int) -> str:
    # huge outputs (dumped arrays, logs): look only at what could be shown
    text = text[:max_chars * 4].replace("\r\n", "\n")
    # progress bars redraw with \r: keep each line's last state
    lines = [ANSI.sub("", line.rsplit("\r", 1)[-1]) for line in text.rstrip("\n").split("\n")]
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


def _save(data: bytes, ext: str, out_dir: str) -> str:
    key = hashlib.sha1(data).hexdigest()
    p = os.path.join(out_dir, f"{key}.{ext}")
    if not os.path.exists(p):
        with open(p, "wb") as f:
            f.write(data)
    return p


def convert(nb_path: str, cache_dir: str) -> tuple[str, str]:
    """Write the Markdown version of ``nb_path`` into ``cache_dir``; return (md path, title)."""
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
                    title = re.sub(r"[*_`]", "", m.group(1)).strip()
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
            for out in cell.get("outputs") or []:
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
    title = title or tidy_name(nb_path)
    key = hashlib.sha1(os.path.abspath(nb_path).encode()).hexdigest()[:12]
    md = os.path.join(cache_dir, f"{key}-{re.sub(r'[^A-Za-z0-9]+', '-', tidy_name(nb_path))[:60]}.md")
    with open(md, "w", encoding="utf-8") as f:
        f.write(plain_letters("\n\n".join(parts)) + "\n")
    return md, title


# 𝑡, 𝛼, 𝐵 … (Mathematical Alphanumeric Symbols, pasted from web pages) are in none of the bundled fonts
MATH_ALNUM = re.compile("[\U0001D400-\U0001D7FF]")


# C0/C1 control characters (stray escapes, mis-decoded bytes) print as boxes from a fallback font
CONTROL = re.compile("[\x00-\x08\x0b\x0c\x0e-\x1f\x7f-\x9f]")


def plain_letters(text: str) -> str:
    text = CONTROL.sub("", text)
    return MATH_ALNUM.sub(lambda m: unicodedata.normalize("NFKC", m.group(0)), text)


TEXT_SPECIAL = re.compile(r"([\\`*_\[\]<>#|~])")


def text_to_markdown(txt_path: str, cache_dir: str) -> str:
    """A plain-text note as Markdown that prints exactly as written (``__init__``, ``*args``, ``#`` …)."""
    os.makedirs(cache_dir, exist_ok=True)
    with open(txt_path, encoding="utf-8", errors="replace") as f:
        lines = f.read().replace("\r\n", "\n").split("\n")
    out = [TEXT_SPECIAL.sub(r"\\\1", plain_letters(ANSI.sub("", line))) for line in lines]
    key = hashlib.sha1(os.path.abspath(txt_path).encode()).hexdigest()[:12]
    md = os.path.join(cache_dir, f"{key}-{re.sub(r'[^A-Za-z0-9]+', '-', tidy_name(txt_path))[:60]}.md")
    with open(md, "w", encoding="utf-8") as f:
        f.write("\n".join(out))
    return md
