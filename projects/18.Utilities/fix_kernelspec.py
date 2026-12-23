#!/usr/bin/env python3
"""Make every notebook in this repo use the single "ai-ml-ds" Jupyter kernel.

The kernel name is not written down here: it is the project name in pyproject.toml. The same
name is used for the kernel's id and for the label shown in the kernel picker.

The repo has ONE environment: the root .venv built from pyproject.toml / uv.lock,
registered as the Jupyter kernel "ai-ml-ds". VS Code sometimes saves notebooks with
kernelspec name "python3", and on this machine "python3" is the Anaconda kernel, so
Jupyter / nbconvert / other tools then run them in the wrong environment.

Only the kernelspec block is rewritten; the rest of the file stays byte-for-byte the
same (indentation, key order, CRLF line endings), so git diffs stay tiny.

Usage (from anywhere inside the repo):
    .venv/bin/python projects/18.Utilities/fix_kernelspec.py            # fix all notebooks in the repo
    .venv/bin/python projects/18.Utilities/fix_kernelspec.py --check    # only report, exit 1 if any are wrong
    .venv/bin/python projects/18.Utilities/fix_kernelspec.py a.ipynb    # fix specific files (used by the git hook)
"""

from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path

# the repo root is the nearest folder above this script that holds pyproject.toml
PYPROJECT = next(p / "pyproject.toml" for p in Path(__file__).resolve().parents if (p / "pyproject.toml").is_file())


def project_name() -> str:
    # [project] name. A regex, because the git hook may run on a Python without tomllib.
    m = re.search(r'^\[project\][^\[]*?^name\s*=\s*"([^"]+)"', PYPROJECT.read_text(encoding="utf-8"), re.M | re.S)
    if not m:
        raise SystemExit(f"No [project] name found in {PYPROJECT}")
    return m.group(1)


KERNEL_NAME = project_name()
KERNELSPEC = {"display_name": KERNEL_NAME, "language": "python", "name": KERNEL_NAME}

# a flat "kernelspec": { ... } object (kernelspecs never contain nested objects)
_BLOCK = re.compile(r'("kernelspec"\s*:\s*)\{[^{}]*\}')


def repo_root() -> Path:
    out = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True, check=True)
    return Path(out.stdout.strip())


def all_notebooks(root: Path) -> list[Path]:
    # tracked + untracked (not ignored) notebooks, NUL-separated so odd file names survive
    out = subprocess.run(["git", "ls-files", "-z", "-co", "--exclude-standard", "--", "*.ipynb"],
                         cwd=root, capture_output=True, check=True).stdout
    paths = [root / p for p in out.decode("utf-8").split("\0") if p]
    skip = ("/.venv/", "/node_modules/", "/.ipynb_checkpoints/")
    return [p for p in paths if not any(s in f"/{p.relative_to(root).as_posix()}" for s in skip)]


def _render_block(old_block: str) -> str:
    # Render KERNELSPEC in the same style (indentation, newline) as the block it replaces
    newline = "\r\n" if "\r\n" in old_block else "\n"
    m = re.search(r'\n([ \t]*)"', old_block)
    if not m:                                            # compact one-line block
        return json.dumps(KERNELSPEC, ensure_ascii=False, separators=(",", ":"))
    inner = m.group(1)
    closing = re.search(r'\n([ \t]*)\}$', old_block)
    outer = closing.group(1) if closing else inner[:-1]
    items = [f'{inner}{json.dumps(k)}: {json.dumps(v, ensure_ascii=False)}' for k, v in KERNELSPEC.items()]
    return "{" + newline + ("," + newline).join(items) + newline + outer + "}"


def fix_file(path: Path, check_only: bool = False) -> str:
    # Returns "ok", "fixed", "wrong" (check mode) or "skipped: <reason>"
    try:
        raw = path.read_bytes()
        text = raw.decode("utf-8-sig")
        nb = json.loads(text)
    except (UnicodeDecodeError, json.JSONDecodeError, OSError) as exc:
        return f"skipped: not a JSON notebook ({type(exc).__name__})"
    if not isinstance(nb, dict) or "cells" not in nb:
        return "skipped: not a notebook"

    ks = nb.get("metadata", {}).get("kernelspec") or {}
    if ks.get("name") == KERNEL_NAME and ks.get("display_name") == KERNEL_NAME:
        return "ok"
    if check_only:
        return "wrong"

    m = _BLOCK.search(text)
    if m:                                                 # surgical replace of just this block
        block = text[m.end(1):m.end()]
        text = text[:m.end(1)] + _render_block(block) + text[m.end():]
    else:                                                 # no kernelspec yet: re-serialise in Jupyter's style
        nb.setdefault("metadata", {})["kernelspec"] = dict(KERNELSPEC)
        newline = "\r\n" if "\r\n" in text else "\n"
        text = json.dumps(nb, indent=1, ensure_ascii=False).replace("\n", newline) + newline

    json.loads(text)                                      # never write broken JSON
    bom = "\ufeff" if raw.startswith(b"\xef\xbb\xbf") else ""
    path.write_bytes((bom + text).encode("utf-8"))
    return "fixed"


def installed_kernel_problem() -> str:
    # The registered kernel must have the project's name and run this repo's .venv
    fix = (f"run: .venv/bin/python -m ipykernel install --user --name {KERNEL_NAME} --display-name {KERNEL_NAME}")
    bases = [Path.home() / "Library/Jupyter", Path.home() / ".local/share/jupyter"]
    spec = next((p for b in bases if (p := b / "kernels" / KERNEL_NAME / "kernel.json").exists()), None)
    if spec is None:
        return f"kernel {KERNEL_NAME} is not registered; {fix}"
    kernel = json.loads(spec.read_text(encoding="utf-8"))
    if kernel["display_name"] != KERNEL_NAME:
        return f"the kernel is shown as {kernel['display_name']!r} instead of {KERNEL_NAME!r}; {fix}"
    if Path(kernel["argv"][0]).parent != PYPROJECT.parent / ".venv" / "bin":
        return f"the kernel runs {kernel['argv'][0]}, not this repo's .venv; {fix}"
    return ""


def main(argv: list[str]) -> int:
    check_only = "--check" in argv
    files = [Path(a) for a in argv if not a.startswith("--")]
    root = repo_root()
    targets = [p if p.is_absolute() else Path.cwd() / p for p in files] if files else all_notebooks(root)

    counts: dict[str, int] = {}
    for p in targets:
        if p.suffix != ".ipynb" or not p.exists():
            continue
        status = fix_file(p, check_only)
        key = status.split(":")[0]
        counts[key] = counts.get(key, 0) + 1
        if status != "ok":
            print(f"{status:40s} {p.relative_to(root) if p.is_relative_to(root) else p}")
    print("summary:", ", ".join(f"{k}={v}" for k, v in sorted(counts.items())) or "no notebooks")
    problem = "" if files else installed_kernel_problem()      # only for whole-repo runs
    if problem:
        print("kernel:", problem)
    return 1 if check_only and (counts.get("wrong") or problem) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
