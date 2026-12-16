// Extensión Huitzilopochtli (.hu) — Cliente LSP para Tzitzimime (cero dependencias externas)
const vscode = require("vscode");
const { spawn } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

class LspClient {
    constructor(command, args, env) {
        this.command = command;
        this.args = args;
        this.env = env;
        this.proc = null;
        this.nextId = 1;
        this.pending = new Map();
        this.buffer = Buffer.alloc(0);
        this.onNotification = null;
        this.ready = false;
    }

    start() {
        this.proc = spawn(this.command, this.args, {
            env: this.env,
            stdio: ["pipe", "pipe", "pipe"],
        });
        this.proc.stdout.on("data", (chunk) => this._onData(chunk));
        this.proc.on("exit", () => {
            this.ready = false;
            for (const { reject } of this.pending.values()) {
                reject(new Error("Tzitzimime LSP finalizó"));
            }
            this.pending.clear();
        });
    }

    _onData(chunk) {
        this.buffer = Buffer.concat([this.buffer, chunk]);
        while (true) {
            const sep = this.buffer.indexOf("\r\n\r\n");
            if (sep === -1) break;
            const headerStr = this.buffer.slice(0, sep).toString("ascii");
            const m = /content-length:\s*(\d+)/i.exec(headerStr);
            if (!m) {
                this.buffer = this.buffer.slice(sep + 4);
                continue;
            }
            const len = parseInt(m[1], 10);
            const total = sep + 4 + len;
            if (this.buffer.length < total) break;
            const bodyStr = this.buffer.slice(sep + 4, total).toString("utf8");
            this.buffer = this.buffer.slice(total);
            let msg;
            try {
                msg = JSON.parse(bodyStr);
            } catch {
                continue;
            }
            if (Object.prototype.hasOwnProperty.call(msg, "id")) {
                const entry = this.pending.get(msg.id);
                if (entry) {
                    this.pending.delete(msg.id);
                    if (msg.error) entry.reject(new Error(msg.error.message || "Error LSP"));
                    else entry.resolve(msg.result);
                }
            } else if (msg.method && this.onNotification) {
                this.onNotification(msg.method, msg.params || {});
            }
        }
    }

    _send(obj) {
        if (!this.proc || !this.proc.stdin || this.proc.stdin.destroyed) return;
        const json = JSON.stringify(obj);
        const body = Buffer.from(json, "utf8");
        const header = Buffer.from(`Content-Length: ${body.length}\r\n\r\n`, "ascii");
        this.proc.stdin.write(Buffer.concat([header, body]));
    }

    request(method, params) {
        return new Promise((resolve, reject) => {
            if (!this.proc || this.proc.killed) {
                reject(new Error("LSP no iniciado"));
                return;
            }
            const id = this.nextId++;
            this.pending.set(id, { resolve, reject });
            this._send({ jsonrpc: "2.0", id, method, params });
        });
    }

    notify(method, params) {
        this._send({ jsonrpc: "2.0", method, params });
    }

    async stop() {
        if (!this.proc) return;
        const proc = this.proc;
        this.proc = null;
        this.ready = false;
        try {
            await Promise.race([
                new Promise((resolve) => {
                    const id = this.nextId++;
                    this.pending.set(id, { resolve, reject: resolve });
                    const body = Buffer.from(JSON.stringify({ jsonrpc: "2.0", id, method: "shutdown", params: {} }), "utf8");
                    const header = Buffer.from(`Content-Length: ${body.length}\r\n\r\n`, "ascii");
                    if (proc.stdin && !proc.stdin.destroyed) {
                        proc.stdin.write(Buffer.concat([header, body]));
                        const exitBody = Buffer.from(JSON.stringify({ jsonrpc: "2.0", method: "exit", params: {} }), "utf8");
                        const exitHeader = Buffer.from(`Content-Length: ${exitBody.length}\r\n\r\n`, "ascii");
                        proc.stdin.write(Buffer.concat([exitHeader, exitBody]));
                    }
                }),
                new Promise((resolve) => setTimeout(resolve, 1000)),
            ]);
        } catch {
            // ignorar
        }
        try {
            proc.kill();
        } catch {
            // ignorar
        }
    }
}

function resolverComandoLsp(context) {
    const cfg = vscode.workspace.getConfiguration("huitzilopochtli");
    const custom = (cfg.get("tzitzimimePath") || "").trim();
    if (custom && fs.existsSync(custom)) {
        return { cmd: custom, args: [] };
    }

    const folders = vscode.workspace.workspaceFolders || [];
    for (const f of folders) {
        const wsBin = path.join(f.uri.fsPath, "tzitzimime");
        if (fs.existsSync(wsBin)) return { cmd: wsBin, args: [] };
    }

    const home = os.homedir();
    const candidatosBin = [
        path.join(home, ".huitzilopochtli", "tzitzimime"),
        path.join(home, ".local", "bin", "tzitzimime"),
    ];
    for (const b of candidatosBin) {
        if (fs.existsSync(b)) return { cmd: b, args: [] };
    }

    const bundledPy = path.join(context.extensionPath, "tzitzimime.py");
    if (fs.existsSync(bundledPy)) {
        return { cmd: "python3", args: [bundledPy] };
    }

    for (const f of folders) {
        const wsPy = path.join(f.uri.fsPath, "extras", "tzitzimime", "tzitzimime.py");
        if (fs.existsSync(wsPy)) return { cmd: "python3", args: [wsPy] };
    }

    return null;
}

function resolverEnvLsp() {
    const env = { ...process.env };
    const folders = vscode.workspace.workspaceFolders || [];
    for (const f of folders) {
        if (fs.existsSync(path.join(f.uri.fsPath, "xochi"))) {
            env.HUITZI_RAIZ = f.uri.fsPath;
            break;
        }
    }
    return env;
}

let cliente = null;
let coleccionDiag = null;
const timersCambio = new Map();

function mapCompletionKind(k) {
    if (k === 3) return vscode.CompletionItemKind.Function;
    if (k === 9) return vscode.CompletionItemKind.Module;
    if (k === 14) return vscode.CompletionItemKind.Keyword;
    if (k === 25) return vscode.CompletionItemKind.TypeParameter;
    return vscode.CompletionItemKind.Text;
}

function mapSymbolKind(k) {
    if (k === 12) return vscode.SymbolKind.Function;
    if (k === 23) return vscode.SymbolKind.Struct;
    if (k === 10) return vscode.SymbolKind.Enum;
    if (k === 13) return vscode.SymbolKind.Variable;
    if (k === 14) return vscode.SymbolKind.Constant;
    return vscode.SymbolKind.Object;
}

async function iniciarCliente(context) {
    const cfg = vscode.workspace.getConfiguration("huitzilopochtli");
    if (cfg.get("habilitarLsp") === false) return null;

    const spec = resolverComandoLsp(context);
    if (!spec) return null;

    const c = new LspClient(spec.cmd, spec.args, resolverEnvLsp());
    c.onNotification = (method, params) => {
        if (method === "textDocument/publishDiagnostics" && coleccionDiag && params.uri) {
            const uri = vscode.Uri.parse(params.uri);
            const diags = (params.diagnostics || []).map((d) => {
                const s = d.range?.start || { line: 0, character: 0 };
                const e = d.range?.end || { line: s.line, character: 120 };
                const rango = new vscode.Range(s.line, s.character, e.line, e.character);
                const diag = new vscode.Diagnostic(rango, d.message || "", vscode.DiagnosticSeverity.Error);
                diag.source = d.source || "xochiquetzal";
                return diag;
            });
            coleccionDiag.set(uri, diags);
        }
    };
    c.start();

    const rootUri = vscode.workspace.workspaceFolders?.[0]?.uri?.toString() || null;
    await c.request("initialize", {
        processId: process.pid,
        rootUri,
        capabilities: {},
    });
    c.notify("initialized", {});
    c.ready = true;
    cliente = c;

    for (const doc of vscode.workspace.textDocuments) {
        if (doc.languageId === "huitzilopochtli") {
            c.notify("textDocument/didOpen", {
                textDocument: {
                    uri: doc.uri.toString(),
                    languageId: doc.languageId,
                    version: doc.version,
                    text: doc.getText(),
                },
            });
        }
    }
    return c;
}

async function activate(context) {
    coleccionDiag = vscode.languages.createDiagnosticCollection("huitzilopochtli");
    context.subscriptions.push(coleccionDiag);

    try {
        await iniciarCliente(context);
    } catch {
        cliente = null;
    }

    context.subscriptions.push(
        vscode.workspace.onDidOpenTextDocument((doc) => {
            if (doc.languageId !== "huitzilopochtli" || !cliente || !cliente.ready) return;
            cliente.notify("textDocument/didOpen", {
                textDocument: {
                    uri: doc.uri.toString(),
                    languageId: doc.languageId,
                    version: doc.version,
                    text: doc.getText(),
                },
            });
        }),
        vscode.workspace.onDidChangeTextDocument((ev) => {
            const doc = ev.document;
            if (doc.languageId !== "huitzilopochtli" || !cliente || !cliente.ready) return;
            const key = doc.uri.toString();
            if (timersCambio.has(key)) clearTimeout(timersCambio.get(key));
            timersCambio.set(
                key,
                setTimeout(() => {
                    timersCambio.delete(key);
                    if (!cliente || !cliente.ready) return;
                    cliente.notify("textDocument/didChange", {
                        textDocument: { uri: key, version: doc.version },
                        contentChanges: [{ text: doc.getText() }],
                    });
                }, 250)
            );
        }),
        vscode.workspace.onDidSaveTextDocument((doc) => {
            if (doc.languageId !== "huitzilopochtli" || !cliente || !cliente.ready) return;
            cliente.notify("textDocument/didSave", {
                textDocument: { uri: doc.uri.toString() },
            });
        }),
        vscode.workspace.onDidCloseTextDocument((doc) => {
            if (doc.languageId !== "huitzilopochtli") return;
            if (coleccionDiag) coleccionDiag.delete(doc.uri);
        }),
        vscode.languages.registerCompletionItemProvider(
            "huitzilopochtli",
            {
                async provideCompletionItems(doc, pos) {
                    if (!cliente || !cliente.ready) return [];
                    const res = await cliente.request("textDocument/completion", {
                        textDocument: { uri: doc.uri.toString() },
                        position: { line: pos.line, character: pos.character },
                    });
                    return (res || []).map((it) => {
                        const ci = new vscode.CompletionItem(it.label, mapCompletionKind(it.kind));
                        if (it.detail) ci.detail = it.detail;
                        return ci;
                    });
                },
            },
            "."
        ),
        vscode.languages.registerHoverProvider("huitzilopochtli", {
            async provideHover(doc, pos) {
                if (!cliente || !cliente.ready) return null;
                const res = await cliente.request("textDocument/hover", {
                    textDocument: { uri: doc.uri.toString() },
                    position: { line: pos.line, character: pos.character },
                });
                if (!res || !res.contents) return null;
                const val = typeof res.contents === "string" ? res.contents : res.contents.value || "";
                return new vscode.Hover(new vscode.MarkdownString(val));
            },
        }),
        vscode.languages.registerDocumentSymbolProvider("huitzilopochtli", {
            async provideDocumentSymbols(doc) {
                if (!cliente || !cliente.ready) return [];
                const res = await cliente.request("textDocument/documentSymbol", {
                    textDocument: { uri: doc.uri.toString() },
                });
                return (res || []).map((s) => {
                    const r = new vscode.Range(
                        s.range.start.line,
                        s.range.start.character,
                        s.range.end.line,
                        s.range.end.character
                    );
                    return new vscode.DocumentSymbol(s.name, "", mapSymbolKind(s.kind), r, r);
                });
            },
        }),
        vscode.commands.registerCommand("huitzilopochtli.reiniciarLsp", async () => {
            if (cliente) {
                await cliente.stop();
                cliente = null;
            }
            await iniciarCliente(context);
        })
    );
}

async function deactivate() {
    for (const t of timersCambio.values()) clearTimeout(t);
    timersCambio.clear();
    if (cliente) {
        await cliente.stop();
        cliente = null;
    }
}

module.exports = { activate, deactivate };
