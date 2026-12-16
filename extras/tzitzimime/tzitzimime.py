#!/usr/bin/env python3
"""Tzitzimime — Servidor de Lenguaje (LSP) para Huitzilopochtli (.hu).
Cero dependencias externas: solo biblioteca estándar de Python 3 + `./xochi chequemos`.
"""

import json
import os
import re
import subprocess
import sys
import tempfile
from urllib.parse import unquote, urlparse

def resolver_raiz_repo():
    candidatos = [
        os.environ.get("HUITZI_RAIZ", ""),
        os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..")),
        os.path.expanduser("~/.huitzilopochtli"),
    ]
    for c in candidatos:
        if c and os.path.isfile(os.path.join(c, "xochi")):
            return c
    return os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))


RAIZ_REPO = resolver_raiz_repo()
XOCHI_BIN = os.path.join(RAIZ_REPO, "xochi")

PALABRAS_CLAVE = [
    ("funcion", "Declara una función"),
    ("función", "Declara una función (UTF-8)"),
    ("variable", "Declara una variable local"),
    ("constante", "Declara una constante"),
    ("global", "Declara una variable global"),
    ("estructura", "Declara una estructura de datos"),
    ("fija", "Estructura sin reordenamiento de campos"),
    ("empaquetada", "Estructura sin relleno entre campos"),
    ("union", "Unión de memoria compartida"),
    ("enumeracion", "Enumeración de constantes enteras"),
    ("codice", "Importa un códice o módulo local"),
    ("códice", "Importa un códice o módulo local (UTF-8)"),
    ("publico", "Exporta símbolo fuera del módulo"),
    ("público", "Exporta símbolo fuera del módulo (UTF-8)"),
    ("exportar", "Conserva la función aunque no se invoque (omite La Purga)"),
    ("externa", "Declara función FFI externa"),
    ("si", "Condicional"),
    ("sino_si", "Rama condicional alternativa"),
    ("sino", "Rama por defecto"),
    ("mientras", "Ciclo condicional"),
    ("para", "Ciclo por rango (ej. para i en 0..10:)"),
    ("segun", "Selección múltiple"),
    ("caso", "Caso dentro de segun"),
    ("defecto", "Caso por defecto dentro de segun"),
    ("romper", "Sale del ciclo o segun actual"),
    ("continuar", "Salta a la siguiente iteración"),
    ("retornar", "Devuelve un valor desde la función"),
    ("al_salir", "Ejecuta una acción al salir del bloque"),
    ("dir", "Obtiene la dirección de memoria de una variable"),
    ("asm", "Inserta ensamblador NASM en línea"),
    ("verdadero", "Literal lógico verdadero"),
    ("falso", "Literal lógico falso"),
    ("nulo", "Puntero nulo (0)"),
]

TIPOS_NATIVOS = [
    ("ent64", "Entero con signo de 64 bits"),
    ("ent32", "Entero con signo de 32 bits"),
    ("ent16", "Entero con signo de 16 bits"),
    ("ent8", "Entero con signo de 8 bits"),
    ("nat64", "Entero sin signo de 64 bits"),
    ("nat32", "Entero sin signo de 32 bits"),
    ("nat16", "Entero sin signo de 16 bits"),
    ("nat8", "Entero sin signo de 8 bits"),
    ("real64", "Punto flotante IEEE 754 de 64 bits"),
    ("real32", "Punto flotante IEEE 754 de 32 bits"),
    ("carac", "Carácter de 1 byte"),
    ("logico", "Valor lógico (1 o 0)"),
    ("lógico", "Valor lógico (UTF-8)"),
    ("texto", "Cadena terminada en '\\0'"),
    ("puntero", "Puntero tipado"),
    ("nada", "Sin valor de retorno"),
]

MIEMBROS_MODULO = {
    "consola": [
        ("escribir", "escribir(s: texto) — Imprime cadena"),
        ("escribir_ent", "escribir_ent(n: ent64) — Imprime entero"),
        ("escribir_real", "escribir_real(x: real64) — Imprime real64"),
        ("leer_linea", "leer_linea() -> texto — Lee línea de entrada"),
        ("leer_ent", "leer_ent() -> ent64 — Lee entero"),
        ("leer_real", "leer_real() -> real64 — Lee real64"),
        ("leer_carac", "leer_carac() -> carac — Lee un carácter"),
        ("tecla_sin_espera", "tecla_sin_espera() -> carac — Lectura no bloqueante"),
    ],
    "sistema": [
        ("queargumentos", "queargumentos() -> ent64 — argc"),
        ("cualargumento", "cualargumento(i: ent64) -> texto — argv[i]"),
        ("quees", "quees(nombre: texto) -> texto — Variable de entorno"),
        ("dormir_ms", "dormir_ms(ms: ent64) — Pausa en milisegundos"),
        ("terminalo", "terminalo(codigo: ent64) — Finaliza el proceso"),
    ],
    "archivo": [
        ("leelo", "leelo(ruta: texto) -> texto — Lee archivo completo"),
        ("escribelo", "escribelo(ruta: texto, contenido: texto) -> ent64 — Escribe archivo"),
        ("verificalo", "verificalo(ruta: texto) -> ent64 — 1 si existe, 0 si no"),
        ("borralo", "borralo(ruta: texto) -> ent64 — Elimina archivo (0 si éxito)"),
    ],
    "memoria": [
        ("damebloque", "damebloque(bytes: ent64) -> puntero nat8 — Reserva bloque"),
        ("adiosbloque", "adiosbloque(p: puntero nat8) — Libera bloque"),
        ("damebytes", "damebytes(arena, bytes: ent64) -> puntero nat8 — Reserva en arena"),
        ("creaarena", "creaarena(tam: ent64) -> puntero nat8 — Crea arena lineal"),
        ("terminaarena", "terminaarena(arena) — Libera arena"),
        ("copialoya", "copialoya(dst, src, n: ent64) — Copia n bytes"),
        ("llenaloya", "llenaloya(dst, val: ent64, n: ent64) — Rellena n bytes"),
    ],
    "mate": [
        ("raizcuadrada", "raizcuadrada(x: real64) -> real64"),
        ("leytlatoani", "leytlatoani(x) — Valor absoluto"),
        ("minimo", "minimo(a, b)"),
        ("maximo", "maximo(a, b)"),
        ("potencia", "potencia(base, exp)"),
    ],
    "texto": [
        ("cuentaletra", "cuentaletra(s: texto) -> ent64 — Longitud sin '\\0'"),
        ("comparaletra", "comparaletra(a: texto, b: texto) -> ent64 — 0 si iguales"),
        ("buscaletra", "buscaletra(pajar: texto, aguja: texto) -> ent64 — Índice o -1"),
        ("convierteaent", "convierteaent(s: texto) -> ent64 — Texto a entero"),
        ("conviertealetra", "conviertealetra(n: ent64) -> texto — Entero a texto"),
    ],
    "wayland": [
        ("abrir", "abrir(ancho, alto, titulo) -> puntero Ventana"),
        ("cerrar", "cerrar(v)"),
        ("limpiar", "limpiar(v, color)"),
        ("pixel", "pixel(v, x, y, color)"),
        ("rectangulo", "rectangulo(v, x, y, w, h, color)"),
        ("texto_en", "texto_en(v, x, y, s, color)"),
        ("presentar", "presentar(v)"),
        ("evento", "evento(v) -> ent64"),
        ("tecla", "tecla(v) -> ent64"),
        ("clic", "clic(v) -> ent64"),
        ("raton_x", "raton_x(v) -> ent64"),
        ("raton_y", "raton_y(v) -> ent64"),
        ("alternar_pantalla_completa", "alternar_pantalla_completa(v)"),
    ],
    "ventana": [
        ("abrir", "abrir(ancho, alto, titulo) -> puntero Ventana"),
        ("cerrar", "cerrar(v)"),
        ("limpiar", "limpiar(v, color)"),
        ("rectangulo", "rectangulo(v, x, y, w, h, color)"),
        ("texto_en", "texto_en(v, x, y, s, color)"),
        ("presentar", "presentar(v)"),
        ("evento", "evento(v) -> ent64"),
        ("tecla", "tecla(v) -> ent64"),
    ],
    "red": [
        ("iniciar", "iniciar() -> ent64"),
        ("finalizar", "finalizar()"),
        ("tcp_conectar", "tcp_conectar(ip, puerto) -> ent64"),
        ("tcp_escuchar", "tcp_escuchar(puerto) -> ent64"),
        ("tcp_aceptar", "tcp_aceptar(srv) -> ent64"),
        ("tcp_enviar", "tcp_enviar(sock, buf, len) -> ent64"),
        ("tcp_recibir", "tcp_recibir(sock, buf, cap) -> ent64"),
        ("udp_abrir", "udp_abrir(puerto) -> ent64"),
        ("udp_enviar_texto", "udp_enviar_texto(sock, ip, puerto, msg) -> ent64"),
        ("udp_recibir", "udp_recibir(sock, buf, cap) -> ent64"),
        ("establecer_timeout", "establecer_timeout(sock, ms) -> ent64"),
        ("resolver", "resolver(host, ip_out) -> ent64"),
        ("ahora_ms", "ahora_ms() -> ent64"),
        ("cerrar", "cerrar(sock)"),
    ],
    "tls": [
        ("conectar", "conectar(host, puerto) -> puntero TlsConexion"),
        ("enviar_texto", "enviar_texto(c, msg) -> ent64"),
        ("recibir", "recibir(c, buf, cap) -> ent64"),
        ("cerrar", "cerrar(c)"),
    ],
    "hilos": [
        ("lanzar", "lanzar(fn, arg) -> ent64"),
        ("esperar", "esperar(hilo) -> ent64"),
        ("candado_crear", "candado_crear() -> puntero Candado"),
        ("candado_entrar", "candado_entrar(c)"),
        ("candado_salir", "candado_salir(c)"),
        ("candado_destruir", "candado_destruir(c)"),
        ("nucleos", "nucleos() -> ent64"),
    ],
    "lista": [
        ("crear", "crear(cap_ini) -> puntero Lista"),
        ("destruir", "destruir(l)"),
        ("agregar", "agregar(l, val)"),
        ("obtener", "obtener(l, idx) -> ent64"),
        ("poner", "poner(l, idx, val)"),
        ("quitar_ultimo", "quitar_ultimo(l) -> ent64"),
        ("longitud", "longitud(l) -> ent64"),
        ("limpiar", "limpiar(l)"),
    ],
    "mapa": [
        ("crear", "crear(cap_ini) -> puntero Mapa"),
        ("destruir", "destruir(m)"),
        ("poner", "poner(m, clave, valor)"),
        ("obtener", "obtener(m, clave) -> ent64"),
        ("tiene", "tiene(m, clave) -> ent64"),
        ("eliminar", "eliminar(m, clave) -> ent64"),
        ("longitud", "longitud(m) -> ent64"),
    ],
    "json": [
        ("analizar", "analizar(src: texto) -> puntero JsonValor"),
        ("destruir", "destruir(v)"),
        ("campo", "campo(v, clave) -> puntero JsonValor"),
        ("elem", "elem(v, idx) -> puntero JsonValor"),
        ("como_ent", "como_ent(v) -> ent64"),
        ("como_texto", "como_texto(v) -> texto"),
        ("como_logico", "como_logico(v) -> ent64"),
    ],
    "pruebas": [
        ("iniciar", "iniciar(nombre: texto)"),
        ("asegurar", "asegurar(cond: logico, desc: texto)"),
        ("asegurar_igual", "asegurar_igual(esperado, actual, desc)"),
        ("asegurar_texto", "asegurar_texto(esperado, actual, desc)"),
        ("resumen", "resumen() -> ent64"),
    ],
}

HOVER_DOCS = {k: d for k, d in PALABRAS_CLAVE + TIPOS_NATIVOS}
for _mod, _items in MIEMBROS_MODULO.items():
    HOVER_DOCS[_mod] = f"Códice `{_mod}` ({len(_items)} funciones principales)"
    for _fn, _desc in _items:
        HOVER_DOCS[f"{_mod}.{_fn}"] = f"`{_mod}.{_fn}`: {_desc}"

DOCUMENTOS = {}


def leer_mensaje():
    headers = {}
    while True:
        linea = sys.stdin.buffer.readline()
        if not linea:
            return None
        if linea in (b"\r\n", b"\n"):
            break
        if b":" in linea:
            k, v = linea.decode("utf-8", errors="replace").split(":", 1)
            headers[k.strip().lower()] = v.strip()
    length = int(headers.get("content-length", "0"))
    if length <= 0:
        return None
    cuerpo = sys.stdin.buffer.read(length)
    return json.loads(cuerpo.decode("utf-8"))


def enviar_mensaje(obj):
    data = json.dumps(obj, ensure_ascii=False).encode("utf-8")
    cab = f"Content-Length: {len(data)}\r\n\r\n".encode("ascii")
    sys.stdout.buffer.write(cab + data)
    sys.stdout.buffer.flush()


def enviar_respuesta(req_id, result):
    enviar_mensaje({"jsonrpc": "2.0", "id": req_id, "result": result})


def enviar_notificacion(method, params):
    enviar_mensaje({"jsonrpc": "2.0", "method": method, "params": params})


def uri_a_ruta(uri):
    parsed = urlparse(uri)
    if parsed.scheme == "file":
        return unquote(parsed.path)
    return ""


def diagnosticar(uri, texto):
    ruta = uri_a_ruta(uri)
    carpeta = os.path.dirname(ruta) if ruta and os.path.isdir(os.path.dirname(ruta)) else "/tmp"
    diags = []
    if not os.path.isfile(XOCHI_BIN):
        return diags

    fd, tmp_path = tempfile.mkstemp(prefix=".tzitzimime_", suffix=".hu", dir=carpeta)
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as f:
            f.write(texto)
        proc = subprocess.run(
            [XOCHI_BIN, "chequemos", tmp_path],
            cwd=RAIZ_REPO,
            capture_output=True,
            text=True,
            timeout=10,
        )
        salida = (proc.stdout or "") + "\n" + (proc.stderr or "")
        for linea in salida.splitlines():
            m = re.match(r"^.*?:(\d+):\s*(?:error|aviso):\s*(.+)$", linea)
            if m:
                lnum = max(0, int(m.group(1)) - 1)
                msg = m.group(2).strip()
                diags.append({
                    "range": {
                        "start": {"line": lnum, "character": 0},
                        "end": {"line": lnum, "character": 120},
                    },
                    "severity": 1,
                    "source": "xochiquetzal",
                    "message": msg,
                })
    except Exception:
        pass
    finally:
        try:
            os.unlink(tmp_path)
        except OSError:
            pass
    return diags


def publicar_diagnosticos(uri):
    texto = DOCUMENTOS.get(uri, "")
    diags = diagnosticar(uri, texto)
    enviar_notificacion(
        "textDocument/publishDiagnostics",
        {"uri": uri, "diagnostics": diags},
    )


def completado(uri, pos):
    texto = DOCUMENTOS.get(uri, "")
    lineas = texto.splitlines()
    line_idx = pos.get("line", 0)
    char_idx = pos.get("character", 0)
    linea = lineas[line_idx] if 0 <= line_idx < len(lineas) else ""
    prefijo = linea[:char_idx]

    m_mod = re.search(r"([A-Za-z_ñÑáéíóúÁÉÍÓÚ0-9]+)\.[A-Za-z_0-9]*$", prefijo)
    if m_mod:
        mod = m_mod.group(1)
        if mod in MIEMBROS_MODULO:
            return [
                {"label": fn, "kind": 3, "detail": desc}
                for fn, desc in MIEMBROS_MODULO[mod]
            ]

    items = []
    for kw, desc in PALABRAS_CLAVE:
        items.append({"label": kw, "kind": 14, "detail": desc})
    for tp, desc in TIPOS_NATIVOS:
        items.append({"label": tp, "kind": 25, "detail": desc})
    for mod in MIEMBROS_MODULO:
        items.append({"label": mod, "kind": 9, "detail": f"Códice {mod}"})
    return items


def hover(uri, pos):
    texto = DOCUMENTOS.get(uri, "")
    lineas = texto.splitlines()
    line_idx = pos.get("line", 0)
    char_idx = pos.get("character", 0)
    if not (0 <= line_idx < len(lineas)):
        return None
    linea = lineas[line_idx]
    if char_idx > len(linea):
        char_idx = len(linea)
    iz = char_idx
    while iz > 0 and (linea[iz - 1].isalnum() or linea[iz - 1] in "_."):
        iz -= 1
    de = char_idx
    while de < len(linea) and (linea[de].isalnum() or linea[de] in "_"):
        de += 1
    token = linea[iz:de].strip(".")
    if token in HOVER_DOCS:
        return {"contents": {"kind": "markdown", "value": HOVER_DOCS[token]}}
    simple = token.split(".")[-1] if "." in token else token
    if simple in HOVER_DOCS:
        return {"contents": {"kind": "markdown", "value": HOVER_DOCS[simple]}}
    return None


def simbolos_documento(uri):
    texto = DOCUMENTOS.get(uri, "")
    sims = []
    pat = re.compile(
        r"^(?:publico\s+|público\s+|exportar\s+|externa\s+)*"
        r"(funcion|función|estructura|union|enumeracion|global|constante)\s+"
        r"(?:\([^)]*\)\s*)?([A-Za-z_ñÑáéíóúÁÉÍÓÚ][A-Za-z_0-9ñÑáéíóúÁÉÍÓÚ]*)"
    )
    kind_map = {
        "funcion": 12,
        "función": 12,
        "estructura": 23,
        "union": 23,
        "enumeracion": 10,
        "global": 13,
        "constante": 14,
    }
    for idx, linea in enumerate(texto.splitlines()):
        m = pat.match(linea.strip())
        if m:
            clase, nombre = m.group(1), m.group(2)
            sims.append({
                "name": nombre,
                "kind": kind_map.get(clase, 12),
                "range": {
                    "start": {"line": idx, "character": 0},
                    "end": {"line": idx, "character": len(linea)},
                },
                "selectionRange": {
                    "start": {"line": idx, "character": 0},
                    "end": {"line": idx, "character": len(linea)},
                },
            })
    return sims


def main():
    apagar = False
    while True:
        msg = leer_mensaje()
        if msg is None:
            break
        method = msg.get("method")
        req_id = msg.get("id")
        params = msg.get("params") or {}

        if method == "initialize":
            enviar_respuesta(
                req_id,
                {
                    "capabilities": {
                        "textDocumentSync": 1,
                        "completionProvider": {"triggerCharacters": ["."]},
                        "hoverProvider": True,
                        "documentSymbolProvider": True,
                    },
                    "serverInfo": {"name": "tzitzimime", "version": "1.0.0"},
                },
            )
        elif method == "initialized":
            pass
        elif method == "textDocument/didOpen":
            td = params.get("textDocument", {})
            uri = td.get("uri", "")
            DOCUMENTOS[uri] = td.get("text", "")
            publicar_diagnosticos(uri)
        elif method == "textDocument/didChange":
            td = params.get("textDocument", {})
            uri = td.get("uri", "")
            cambios = params.get("contentChanges", [])
            if cambios:
                DOCUMENTOS[uri] = cambios[-1].get("text", "")
                publicar_diagnosticos(uri)
        elif method == "textDocument/didSave":
            td = params.get("textDocument", {})
            uri = td.get("uri", "")
            if uri in DOCUMENTOS:
                publicar_diagnosticos(uri)
        elif method == "textDocument/completion":
            uri = params.get("textDocument", {}).get("uri", "")
            pos = params.get("position", {})
            enviar_respuesta(req_id, completado(uri, pos))
        elif method == "textDocument/hover":
            uri = params.get("textDocument", {}).get("uri", "")
            pos = params.get("position", {})
            enviar_respuesta(req_id, hover(uri, pos))
        elif method == "textDocument/documentSymbol":
            uri = params.get("textDocument", {}).get("uri", "")
            enviar_respuesta(req_id, simbolos_documento(uri))
        elif method == "shutdown":
            apagar = True
            enviar_respuesta(req_id, None)
        elif method == "exit":
            sys.exit(0 if apagar else 1)
        elif req_id is not None:
            enviar_respuesta(req_id, None)


if __name__ == "__main__":
    main()
