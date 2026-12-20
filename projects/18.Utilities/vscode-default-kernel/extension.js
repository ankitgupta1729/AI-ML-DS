// Workspace Default Kernel: automatically selects a configured Jupyter kernel for
// notebooks in a workspace, so "Run All" works on a brand-new notebook without
// picking a kernel by hand.
//
// Why this is needed: the Jupyter extension only remembers a kernel per notebook
// after you pick it once. A new notebook (or an empty .ipynb file) has no kernel,
// and with several kernels installed VS Code asks every time.
//
// Configure it in the workspace's .vscode/settings.json:
//   "workspaceDefaultKernel.kernelId": "<Jupyter kernel connection id>"
// "${workspaceFolder}" in the id is replaced with the workspace folder path.
// Without that setting the extension does nothing, so other projects are unaffected.

const vscode = require("vscode");

const JUPYTER_ID = "ms-toolsai.jupyter";
const RETRY_MS = 1000;
const GIVE_UP_MS = 90_000;

/** Notebooks (by URI) that were already handled in this session. */
const handled = new Set();
let warnedNotFound = false;

function configuredKernelId(uri) {
    const cfg = vscode.workspace.getConfiguration("workspaceDefaultKernel", uri);
    let id = cfg.get("kernelId", "").trim();
    if (!id) return "";
    const folder = vscode.workspace.getWorkspaceFolder(uri) ?? vscode.workspace.workspaceFolders?.[0];
    if (folder) id = id.split("${workspaceFolder}").join(folder.uri.fsPath);
    return id;
}

function isCandidate(notebook) {
    if (notebook.notebookType !== "jupyter-notebook") return false;
    if (handled.has(notebook.uri.toString())) return false;
    // Only notebooks inside this workspace, or new untitled ones.
    if (notebook.uri.scheme !== "untitled" && !vscode.workspace.getWorkspaceFolder(notebook.uri)) return false;
    const enabled = vscode.workspace.getConfiguration("workspaceDefaultKernel", notebook.uri).get("enabled", true);
    return enabled && configuredKernelId(notebook.uri) !== "";
}

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

async function selectKernel(notebook, log) {
    const key = notebook.uri.toString();
    handled.add(key);
    const kernelId = configuredKernelId(notebook.uri);

    const ext = vscode.extensions.getExtension(JUPYTER_ID);
    if (!ext) { log.appendLine("Jupyter extension not installed."); return; }
    const api = await ext.activate();

    const start = Date.now();
    while (Date.now() - start < GIVE_UP_MS) {
        // Only act while this notebook is the active editor: openNotebook() would
        // otherwise bring it to the front and steal focus from another tab.
        if (vscode.window.activeNotebookEditor?.notebook.uri.toString() !== key) {
            await sleep(RETRY_MS);
            if (notebook.isClosed) return;
            continue;
        }
        try {
            await api.openNotebook(notebook.uri, kernelId);
            log.appendLine(`Selected kernel for ${notebook.uri.fsPath || key}`);
            return;
        } catch (err) {
            // "Kernel ... not found" while the Jupyter extension is still discovering kernels.
            await sleep(RETRY_MS);
            if (notebook.isClosed) return;
        }
    }
    log.appendLine(`Kernel ${kernelId} not found after ${GIVE_UP_MS / 1000}s.`);
    if (!warnedNotFound) {
        warnedNotFound = true;
        vscode.window.showWarningMessage(
            "Workspace Default Kernel: the configured kernel was not found. " +
            "Check 'workspaceDefaultKernel.kernelId' in .vscode/settings.json (see the 'Workspace Default Kernel' output).");
    }
}

function activate(context) {
    const log = vscode.window.createOutputChannel("Workspace Default Kernel");
    context.subscriptions.push(log);

    const consider = (notebook) => {
        if (notebook && isCandidate(notebook)) {
            selectKernel(notebook, log).catch((e) => log.appendLine(String(e)));
        }
    };

    context.subscriptions.push(
        vscode.window.onDidChangeActiveNotebookEditor((editor) => consider(editor?.notebook)),
        vscode.workspace.onDidOpenNotebookDocument(consider),
        vscode.workspace.onDidCloseNotebookDocument((nb) => handled.delete(nb.uri.toString())),
    );
    // Notebooks that were already open when the extension started.
    vscode.workspace.notebookDocuments.forEach(consider);
}

function deactivate() {}

module.exports = { activate, deactivate };
