# notes-to-pdf

Builds the revision PDFs that sit in each module's `pdf/` folder from the
course notes (`Note.md`, `Notes.md`, …). The Markdown sources are **read only** —
the tool never writes to them.

## What it does

1. **Parses** a note into blocks: headings, bare `N.` lecture markers, prose,
   lists, code and screenshots (all the image spellings used in this repo:
   `![](…)`, `! [](…)`, `[1.png](…)`, `images/` or `Images/`).
2. **Places every screenshot next to the sentence it illustrates.** Most course
   notes were captured as *all screenshots of a lecture first, then the
   transcript*. Each screenshot has the lecturer's subtitle burned in, so the
   tool OCRs it (Tesseract, once for the full frame and once for the
   isolated white subtitle text) and finds where those exact words occur in
   the transcript. A monotone alignment (dynamic programming) keeps
   screenshots in their original order; any screenshot without a reliable
   match stays right after the previous one. Notes whose images were placed
   by hand are left exactly as written.
3. **Gives every lecture a real title.** In order of preference: a heading
   the notes already have; the slide title shared by most of the lecture's
   slides (OCR lines validated against the lecture's own vocabulary and
   rejected if they read like sentence fragments); otherwise a key-phrase
   title mined from the lecture's transcript (distinctive 1–3 word phrases,
   TF-IDF across lectures, original acronym casing kept). Figures are
   captioned with their slide titles. The text of the notes is never changed.
4. **Renders** a styled HTML document — cover, contents with page numbers,
   section openers, figures, highlighted code — and prints it with headless
   Chromium (Playwright). A second pass fills in the real page numbers, then
   the PDF gets nested bookmarks ("Lecture 12 · Gradient Descent"), document
   metadata (title, author, subject, keywords) and opens with the bookmark
   panel shown.
5. **Splits** very large courses into volumes of at most ~45 MB (GitHub warns above 50 MB), so every file
   stays well under GitHub's 100 MB limit.

Screenshots are included exactly as captured — full frame, subtitles and all —
only downscaled to 1400 px wide and stored as JPEG to keep file sizes sensible;
Chromium embeds them without re-encoding. Fonts (Inter,
Source Serif 4, JetBrains Mono — SIL Open Font License, see `fonts/`) are
bundled as static TrueType files so the PDFs look the same on every machine.

## Usage

```bash
# one-time setup
sudo apt install tesseract-ocr        # macOS: brew install tesseract
pip install -r tools/notes-to-pdf/requirements.txt
(cd tools/notes-to-pdf && npm install && npx playwright install chromium)

python tools/notes-to-pdf/build.py --list      # what will be built
python tools/notes-to-pdf/build.py             # build everything
python tools/notes-to-pdf/build.py 47 55       # only modules 47 and 55
python tools/notes-to-pdf/build.py --verify     # check every generated PDF
```

OCR text for every screenshot ships in `ocr-cache.json.gz`, so a fresh clone
only needs Tesseract for new screenshots. Prepared images and intermediate
HTML are cached in
`tools/notes-to-pdf/.cache/` (git-ignored), keyed by file content, so
re-builds after editing a note take seconds per course.

## Adding a course

Add an entry to [`catalog.json`](catalog.json):

```json
{"module": "62.My-New-Course", "source": "Note.md", "category": "dl",
 "file": "My-New-Course-Notes", "title": "My New Course", "short": "My Course",
 "provider": "Udemy", "subtitle": "One line about what it covers"}
```

`module` is the folder name (the tool finds it inside any category folder);
`sources` (a list of `{path, title}`) combines several notes into one PDF.

### Courses made of notebooks

For a course that lives in Jupyter notebooks rather than a `Note.md`, list glob patterns
(relative to the module, `**` allowed) under `notebooks` instead of `source`:

```json
{"module": "105.ISLP-Introduction-to-Statistical-Learning-with-Python", "notebooks": ["Chapter_*.ipynb"],
 "category": "ml", "file": "ISLP-Notes", "title": "An Introduction to Statistical Learning with Python",
 "short": "ISLP", "provider": "Book · …", "subtitle": "…"}
```

Patterns are expanded in the order given, and the files each one matches in natural order
(`2.ipynb` before `10.ipynb`); `.ipynb_checkpoints` are ignored. Each notebook becomes a part of
the PDF, titled by its first `#` heading — unless that heading is only "Chapter 1" and the
like — else by its file name ("Chapter_2_Python_Basics" → "Chapter 2 · Python Basics"; a notebook
in a `Chapter04/` folder takes its chapter from the folder). A source can also set `"title"`
itself (see `117.PySpark-Tutorial`). `notes_pdf/notebook.py` reads the
notebook (never writes it) and produces Markdown in the build cache: Markdown cells as written,
code cells as highlighted Python, text output in a lighter *output* block (long output trimmed;
progress bars, `pip install` chatter and placeholder reprs left out), pandas DataFrames as tables,
and figures from cell outputs and attachments as images. Screenshot realignment is skipped for
notebooks, and TeX in Markdown cells (`$…$`, `$$…$$`, `\[…\]`) is typeset with KaTeX; without
`npm install` the maths is printed as TeX instead.

### Plain-text notes

A source ending in `.txt`, or a bare `notes` file, is treated as plain text and printed as
written (`__init__`, `*args` and `#` survive). The builder adds just enough structure to make
it readable: runs of lines that read as code — shell commands, Dockerfile instructions, SQL,
Python — and space-aligned tables become code blocks, a ```` ``` ```` block the author wrote
stays one, numbered lines stay list items, and `(N)` point numbers are set in bold. Prose is
never rewritten. If a text file is really Markdown, mark the source `"format": "markdown"`.
Text and notebooks can be mixed in one `notebooks` list (see `03.SQL`).
Repository docs use `"path"` (relative to the repo root) and `"out_dir"`
instead of `module`/`source` — that is how `docs/AGENTS.pdf` is built.

## Layout

| Path | Purpose |
| --- | --- |
| `build.py` | CLI: catalog → PDFs |
| `catalog.json` | Which notes to build, titles and categories |
| `notes_pdf/parse.py` | Markdown → typed blocks |
| `notes_pdf/notebook.py` | Jupyter notebook → Markdown + figures (for notebook courses) |
| `notes_pdf/ocr.py` | Tesseract OCR with a content-hash cache |
| `notes_pdf/align.py` | Screenshot ↔ transcript alignment |
| `notes_pdf/titles.py` | Lecture and figure titles (slide OCR, key phrases) |
| `notes_pdf/images.py` | Resize and compress screenshots (frames are not altered) |
| `notes_pdf/render.py`, `style.css` | HTML document and print stylesheet |
| `render_pdf.js` | Playwright/Chromium print backend |
| `fonts/` | Bundled fonts and their licences |
| `scan_build.py`, `scans/` | Clean-scan editions of photographed handwritten notebooks (see below) |
| `digital_build.py`, `katex_render.js` | Typeset Markdown with maths (KaTeX) and diagrams (Mermaid) — the digital edition of the notebook |
| `vecfig.py`, `promptfig.py` | Small SVG figure generators used for redrawn notebook sketches |
| `notes_pdf/scan.py` | Photo → clean page: level, blank the background, whiten the paper |

## Handwritten notebooks (clean-scan editions)

`scan_build.py` turns phone photos of a handwritten notebook into a designed PDF without touching
the handwriting:

```bash
pdfimages -j notebook.pdf photos/pg          # one image per page, in notebook order
python tools/notes-to-pdf/scan_build.py photos/ --manifest tools/notes-to-pdf/scans/<name>.json
```

Each photo is turned upright (the manifest lists the page ranges shot sideways), levelled by its
small tilt and cropped to the paper — never *into* the paper, so a neighbouring page caught in the
shot stays rather than risk cutting writing off. The bedsheet or table around the paper is blanked,
and dividing by a blurred estimate of the paper evens out lighting so the page turns white while ink
keeps its colour. The manifest also holds the topic index (parts → topics by starting page) and the
volume split; the builder adds a cover, contents with page numbers, part dividers, running
headers/footers, the notebook page number on every page and nested bookmarks. Cleaned pages are
cached in `.cache/scan/`. The edition in this repository is
[`foundations/04.Theory/Notes`](../../foundations/04.Theory/Notes).
