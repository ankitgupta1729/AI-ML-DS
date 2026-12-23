# Repository Guidelines

## Project Overview
This repository is a comprehensive collection of course notes, tutorials, practice exercises, and utilities covering AI, Machine Learning, Data Science, and modern software engineering tools. It includes hands-on materials for Python, PySpark, SQL, Go, Docker, TensorFlow, PyTorch, LangChain, LangGraph and LlamaIndex, plus a designed revision PDF for every course.

## Project Structure & Module Organization
Material is grouped into domain folders; each holds numbered, self-contained modules (`<category>/<NN>.<Module-Name>/`):
- **`foundations/`**: `01.Python`, `03.SQL`, `04.Theory`, `13.Decorators`, `45.Python-for-Everybody-…`, `101`–`103` (Python for Data Analysis, Advanced Python, Python 3 OOP)
- **`data-engineering/`**: `02.PySpark`, `14.Databricks`, `116` (ETL pipelines with Python), `117` (PySpark tutorial)
- **`machine-learning/`**: `33.AI-Nano-Degree`, `47`–`49` (Andrew Ng ML Specialization), `50.Andrew-Ng-Course-Material` (third-party repos), `68`–`70` (time series forecasting), `104`–`108` (Raschka's Python ML, ISLP, debugging ML models, algorithms from scratch, time series practice)
- **`deep-learning/`**: `51`–`59` (TensorFlow, PyTorch, CNNs, GANs), `109` (Generative Deep Learning)
- **`computer-vision/`**: `71`–`77` (OpenCV, SSD and GANs, Octave image processing, face detection and recognition, speech recognition, face swap and deepfakes, self-supervised representation learning, OpenCV fundamentals, advanced CV with VGG, ResNet, SSD and style transfer), `110` (Python for Microscopists, third-party)
- **`nlp/`**: `60`–`67` (classic NLP, deep learning for NLP, transformers, summarization, the NLP Specialization), `111`–`113` (NLP with PyTorch, NLTK, Hugging Face)
- **`generative-ai/`**: `05.Code`, `17.OpenCode`, `20.LlamaIndex`, `22`–`30`, `32`, `40`, `46` (LLMs, RAG, LangChain, LangGraph, agents, `25.Claude-Code-Deep-Dive`), `114`–`115` (Cohere LLM University, LangChain)
- **`mlops/`**: `31`, `34`–`36`, `39`, `43`, `44` (ML in production, MLflow, CI/CD, GCP)
- **`dev-tools/`**: `09`–`12`, `15.uv_demo`, `21.pipenv-course`, `37`, `38`, `118` (GPU setup checks)
- **`programming-languages/`**: `19.Go`, `41`, `42`, `119` (Prolog)
- **`career/`**: `06`–`08`, `16`, `120` (data science revision summaries)
- **`projects/18.Utilities`**: helper scripts such as `images_to_pdf.py` and `send-mail.py`, chatbots, a website
- **`resources/`**: reference books and links; **`docs/`**: repository-level guides
- **`tools/`**: repository tooling — `notes-to-pdf/` (revision-PDF builder), `spelling/` (reviewed spelling and technical-term corrections for the notes) and `migrate-local-layout.sh`

Inside a course module: `Note.md` (source notes), `images/` (screenshots), `pdf/` (generated revision PDFs), plus notebooks and code.

## Build, Test, and Development Commands

### Python Environment (one for the whole repo)
- **Single venv**: the root `.venv/`, defined by `pyproject.toml` and pinned by `uv.lock`. Python version is in `.python-version` (3.12).
- **Install / update**: `uv sync` at the repo root. **Add a package**: `uv add <pkg>` at the root.
- **Jupyter kernel**: `ai-ml-ds` (→ `.venv/bin/python`). This is the `[project] name` in `pyproject.toml`, and the one name used everywhere: the venv prompt, the kernel's id, its label in the kernel picker, and `name` + `display_name` in every notebook's `metadata.kernelspec`, including new ones.
  - Register it (new machine, or after renaming): `.venv/bin/python -m ipykernel install --user --name ai-ml-ds --display-name ai-ml-ds`.
  - VS Code may save notebooks with `"name": "python3"`, which on this machine is the **Anaconda** kernel. Jupyter, nbconvert and other tools then run them in the wrong environment.
  - Check: `.venv/bin/python projects/18.Utilities/fix_kernelspec.py --check`.
  - Fix: `.venv/bin/python projects/18.Utilities/fix_kernelspec.py` (whole repo, or pass specific files). It rewrites only the kernelspec block and keeps CRLF line endings.
  - Run the fix before executing notebooks with `jupyter nbconvert --execute`.
  - **Auto-selecting the kernel in VS Code.** The Jupyter extension only remembers a kernel per notebook after it was picked once by hand, so a new notebook asks for one on "Run All".
    - The local extension in `projects/18.Utilities/vscode-default-kernel` fixes this. It selects the `ai-ml-ds` kernelspec (id in `.vscode/settings.json` → `workspaceDefaultKernel.kernelId`) whenever a notebook in this repo opens.
    - Install or update: `.venv/bin/python projects/18.Utilities/vscode-default-kernel/build_vsix.py --install`, then run "Developer: Reload Window".
    - In the picker, choose `ai-ml-ds` (under "Jupyter Kernel…"). The ".venv" Python-environment entry of the same name is hidden by `jupyter.kernels.excludePythonEnvironments`. That entry writes `"name": "python3"` into the notebook (the drift above).
- **Do not** create per-folder venvs, Pipfiles or requirements files for running code. The `Pipfile` / `requirements.txt` / `pyproject.toml` files inside course folders (e.g. `dev-tools/15.uv_demo`, `dev-tools/21.pipenv-course`, `generative-ai/24.LangChain2`) are course material only.
- Some course notebooks use CRLF line endings, so keep them unchanged when editing notebook JSON.

### Other languages
- **Go (`programming-languages/19.Go`)**: Standard Go commands like `go run <file>.go`.
- **Octave (`computer-vision/72.Fundamentals-of-Computer-Vision-2025/code`)**: `octave --no-gui --quiet --eval "run('<file>.m')"`, or the VS Code task *Run Octave file* (`.vscode/tasks.json`).

### Revision PDFs
- **Rebuild**: `python tools/notes-to-pdf/build.py [module-number …]` (needs Tesseract, Node + Playwright; see `tools/notes-to-pdf/README.md`).
- **Verify**: `python tools/notes-to-pdf/build.py --verify` checks every generated PDF.
- **Register a new course**: add an entry to `tools/notes-to-pdf/catalog.json`.
- **Notebook courses** (modules `101`–`119`, imported from other repositories of the same account; see each `SOURCE.md`): the catalog entry lists `"notebooks"` glob patterns instead of a note, and the PDF is built from the notebooks' Markdown, code, outputs and figures, with maths typeset by KaTeX (`npm install` in `tools/notes-to-pdf`).
- **Plain-text notes** (`.txt` or extension-less `notes` files, e.g. modules `03`, `07`, `10`, `12`, `120`) print verbatim: runs of shell, Dockerfile, SQL or Python lines and space-aligned tables become code blocks, and `(N)` point numbers are set in bold. Give a source `"format": "markdown"` when the file is really Markdown (as in `16.Improvements`).
- **Docs checks**: `python tools/check_links.py` and `ruff check --config tools/ruff.toml tools/` (both run in CI).
- **Spelling**: fixes to course notes go into `tools/spelling/corrections.tsv` (reviewed, scoped per module) and are applied with `python tools/spelling/apply.py`.
- Never edit files in `pdf/` by hand, and never rewrite course `.md` notes to suit the PDF builder — the builder reads them as they are.

## Coding Style & Naming Conventions
- **Language Dominance**: Python is the primary language, often used in Jupyter Notebooks (`.ipynb`) for interactive learning.
- **Editor settings**: `.editorconfig` defines whitespace rules; recommended VS Code settings live in `.vscode/settings.json`, with `python.terminal.activateEnvironment` disabled to allow manual control.
- **New modules**: take the next free number below `100` and go into the matching category folder. Numbers from `101` up are reserved for modules imported from other repositories (each has a `SOURCE.md`).

## Commit & Pull Request Guidelines
- **Commit Messages**: Use concise, descriptive messages. Common patterns in the repo include "added content" or "Add [topic] setup".
- **Workflow**: Direct commits are common for adding new learning materials. No specific PR template is enforced; see `CONTRIBUTING.md`.
