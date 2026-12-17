#!/usr/bin/env bash
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="/tmp/huitzi_tepexi_audit"
rm -rf "$TMP"
mkdir -p "$TMP"
trap 'rm -rf "$TMP"' EXIT

# Montar entorno aislado en /tmp sin tocar la raíz del repositorio
ln -s "$RAIZ/xochi" "$TMP/xochi"
ln -s "$RAIZ/xochiquetzal" "$TMP/xochiquetzal"
ln -s "$RAIZ/tenoch" "$TMP/tenoch"
ln -s "$RAIZ/chichen" "$TMP/chichen"
ln -s "$RAIZ/tezcatlipoca" "$TMP/tezcatlipoca"
cp -r "$RAIZ/tepexi" "$TMP/tepexi"
cp "$RAIZ/pruebas/auditoria_tepexi.hu" "$TMP/auditoria_tepexi.hu"

cd "$TMP"

echo "=== 1. Auditoría NIST / RFC / PBKDF2 / CSPRNG / Estrés en Linux x86-64 ==="
./xochi compilemos auditoria_tepexi.hu -o "$TMP/auditoria_lin" -lc
"$TMP/auditoria_lin"

echo ""
echo "=== 2. Auditoría NIST / RFC / PBKDF2 / BCryptGenRandom en Windows x64 (Wine) ==="
sed 's/tepexi\.azar/tepexi.azar_win/; s/azar\./azar_win./g; s/chichen\.red/chichen.red_win/; s/red\./red_win./g' \
    auditoria_tepexi.hu > "$TMP/auditoria_win.hu"
"$RAIZ/xochiquetzal/xochiquetzal_bin" "$TMP/auditoria_win.hu" "$TMP/auditoria_win.asm" windows-x64
nasm -f win64 "$TMP/auditoria_win.asm" -o "$TMP/auditoria_win.obj"
lld-link "$TMP/auditoria_win.obj" /subsystem:console /entry:mainCRTStartup \
    /usr/lib/wine/x86_64-windows/libkernel32.a \
    /usr/lib/wine/x86_64-windows/libws2_32.a \
    /usr/lib/wine/x86_64-windows/libbcrypt.a \
    /out:"$TMP/auditoria_win.exe"
WINEDEBUG=-all timeout 60 wine "$TMP/auditoria_win.exe" | tr -d '\r'

echo ""
echo "=== 3. Fuzzing diferencial (550 casos aleatorios vs OpenSSL/Python hashlib) ==="
cat <<'HU' > "$TMP/fuzz_cli.hu"
codice<tenoch.consola>;
codice<tenoch.sistema>;
codice<tenoch.memoria>;
codice<tenoch.texto>;
codice<tepexi.cripto>;
codice<tepexi.aead>;

funcion hex_a_bytes(hex_s: texto, out: puntero nat8) -> ent64:
    variable n: ent64 = texto.cuentaletra(hex_s);
    variable i: ent64 = 0;
    mientras i < n:
        variable c0: ent64 = ent64(hex_s[i]);
        variable c1: ent64 = ent64(hex_s[i + 1]);
        variable v0: ent64 = c0 - 48;
        si c0 >= 97:
            v0 = c0 - 87;
        variable v1: ent64 = c1 - 48;
        si c1 >= 97:
            v1 = c1 - 87;
        out[i / 2] = nat8((v0 << 4) | v1);
        i += 2;
    retornar n / 2;

funcion principal() -> ent64:
    variable modo: texto = sistema.cualargumento(1);
    variable hex_in: texto = sistema.cualargumento(2);
    variable len_in: ent64 = texto.cuentaletra(hex_in) / 2;
    variable buf: puntero nat8 = memoria.damebloque(len_in + 16);
    hex_a_bytes(hex_in, buf);
    variable out_h: carac[65];

    si texto.comparaletra(modo, "sha256") == 0:
        cripto.sha256_hex(buf, len_in, dir(out_h));
        consola.escribir(dir(out_h));
        consola.escribir("\n");
    sino_si texto.comparaletra(modo, "hmac") == 0:
        variable msg_hex: texto = sistema.cualargumento(3);
        variable mlen: ent64 = texto.cuentaletra(msg_hex) / 2;
        variable mbuf: puntero nat8 = memoria.damebloque(mlen + 16);
        hex_a_bytes(msg_hex, mbuf);
        cripto.hmac_sha256_hex(buf, len_in, mbuf, mlen, dir(out_h));
        consola.escribir(dir(out_h));
        consola.escribir("\n");
        memoria.adiosbloque(mbuf);
    sino_si texto.comparaletra(modo, "pbkdf2") == 0:
        variable sal_hex: texto = sistema.cualargumento(3);
        variable slen: ent64 = texto.cuentaletra(sal_hex) / 2;
        variable sbuf: puntero nat8 = memoria.damebloque(slen + 16);
        hex_a_bytes(sal_hex, sbuf);
        variable iters: ent64 = texto.convierteaent(sistema.cualargumento(4));
        variable dklen: ent64 = texto.convierteaent(sistema.cualargumento(5));
        variable dkbuf: puntero nat8 = memoria.damebloque(dklen + 8);
        variable dkhex: puntero carac = memoria.damebloque(dklen * 2 + 4);
        cripto.pbkdf2_hmac_sha256(buf, len_in, sbuf, slen, iters, dkbuf, dklen);
        cripto.bytes_a_hex(dkbuf, dklen, dkhex);
        consola.escribir(dkhex);
        consola.escribir("\n");
        memoria.adiosbloque(dkhex);
        memoria.adiosbloque(dkbuf);
        memoria.adiosbloque(sbuf);
    sino_si texto.comparaletra(modo, "b64enc") == 0:
        variable bbuf: puntero carac = memoria.damebloque(((len_in + 2) / 3) * 4 + 8);
        cripto.base64_codificar(buf, len_in, bbuf);
        consola.escribir(bbuf);
        consola.escribir("\n");
        memoria.adiosbloque(bbuf);
    sino_si texto.comparaletra(modo, "b64dec") == 0:
        variable dec_cap: ent64 = texto.cuentaletra(hex_in) + 8;
        variable dbuf: puntero nat8 = memoria.damebloque(dec_cap);
        variable dn: ent64 = cripto.base64_decodificar(hex_in, dbuf, dec_cap);
        si dn < 0:
            consola.escribir("ERR\n");
        sino:
            variable dhex: puntero carac = memoria.damebloque(dn * 2 + 4);
            cripto.bytes_a_hex(dbuf, dn, dhex);
            consola.escribir(dhex);
            consola.escribir("\n");
            memoria.adiosbloque(dhex);
        memoria.adiosbloque(dbuf);
    sino_si texto.comparaletra(modo, "aead_enc") == 0:
        variable nonce_h: texto = sistema.cualargumento(3);
        variable aad_h: texto = sistema.cualargumento(4);
        variable pt_h: texto = sistema.cualargumento(5);
        variable nbuf: nat8[12];
        hex_a_bytes(nonce_h, dir(nbuf));
        variable alen: ent64 = texto.cuentaletra(aad_h) / 2;
        variable abuf: puntero nat8 = memoria.damebloque(alen + 4);
        hex_a_bytes(aad_h, abuf);
        variable plen: ent64 = texto.cuentaletra(pt_h) / 2;
        variable pbuf: puntero nat8 = memoria.damebloque(plen + 4);
        variable cbuf: puntero nat8 = memoria.damebloque(plen + 4);
        hex_a_bytes(pt_h, pbuf);
        variable tbuf: nat8[16];
        aead.aead_cifrar(buf, dir(nbuf), abuf, alen, pbuf, plen, cbuf, dir(tbuf));
        variable chex: puntero carac = memoria.damebloque(plen * 2 + 4);
        variable thex: carac[33];
        cripto.bytes_a_hex(cbuf, plen, chex);
        cripto.bytes_a_hex(dir(tbuf), 16, dir(thex));
        consola.escribir(chex);
        consola.escribir(" ");
        consola.escribir(dir(thex));
        consola.escribir("\n");
        memoria.adiosbloque(chex);
        memoria.adiosbloque(cbuf);
        memoria.adiosbloque(pbuf);
        memoria.adiosbloque(abuf);
    sino_si texto.comparaletra(modo, "aead_dec") == 0:
        variable nonce_h: texto = sistema.cualargumento(3);
        variable aad_h: texto = sistema.cualargumento(4);
        variable ct_h: texto = sistema.cualargumento(5);
        variable tag_h: texto = sistema.cualargumento(6);
        variable nbuf: nat8[12];
        hex_a_bytes(nonce_h, dir(nbuf));
        variable alen: ent64 = texto.cuentaletra(aad_h) / 2;
        variable abuf: puntero nat8 = memoria.damebloque(alen + 4);
        hex_a_bytes(aad_h, abuf);
        variable clen: ent64 = texto.cuentaletra(ct_h) / 2;
        variable cbuf: puntero nat8 = memoria.damebloque(clen + 4);
        variable pbuf: puntero nat8 = memoria.damebloque(clen + 4);
        hex_a_bytes(ct_h, cbuf);
        variable tbuf: nat8[16];
        hex_a_bytes(tag_h, dir(tbuf));
        variable rc: ent64 = aead.aead_descifrar(buf, dir(nbuf), abuf, alen, cbuf, clen, dir(tbuf), pbuf);
        si rc != 0:
            consola.escribir("ERR\n");
        sino:
            variable phex: puntero carac = memoria.damebloque(clen * 2 + 4);
            cripto.bytes_a_hex(pbuf, clen, phex);
            consola.escribir(phex);
            consola.escribir("\n");
            memoria.adiosbloque(phex);
        memoria.adiosbloque(pbuf);
        memoria.adiosbloque(cbuf);
        memoria.adiosbloque(abuf);
    memoria.adiosbloque(buf);
    retornar 0;
HU

./xochi compilemos "$TMP/fuzz_cli.hu" -o "$TMP/fuzz_cli"

python3 - "$TMP/fuzz_cli" <<'PY'
import base64, hashlib, hmac, random, subprocess, sys

cli = sys.argv[1]
rng = random.Random(20261216)

# 200 casos SHA-256
boundary_lens = [0, 1, 2, 3, 54, 55, 56, 57, 63, 64, 65, 118, 119, 120, 127, 128, 129]
for i in range(200):
    ln = boundary_lens[i] if i < len(boundary_lens) else rng.randint(0, 4096)
    data = rng.randbytes(ln)
    got = subprocess.check_output([cli, "sha256", data.hex()], text=True).strip()
    exp = hashlib.sha256(data).hexdigest()
    assert got == exp, f"SHA256 mismatch len={ln}"

# 150 casos HMAC-SHA256
for i in range(150):
    klen = rng.choice([0, 1, 32, 63, 64, 65, 131]) if i < 20 else rng.randint(0, 150)
    mlen = rng.randint(0, 1024)
    key = rng.randbytes(klen)
    msg = rng.randbytes(mlen)
    got = subprocess.check_output([cli, "hmac", key.hex(), msg.hex()], text=True).strip()
    exp = hmac.new(key, msg, hashlib.sha256).hexdigest()
    assert got == exp, f"HMAC mismatch klen={klen} mlen={mlen}"

# 50 casos PBKDF2-HMAC-SHA256 (claves 0..100B, sal 0..64B, iters 1..250, dk 1..80B)
for i in range(50):
    plen = rng.choice([0, 1, 32, 64, 65, 96]) if i < 10 else rng.randint(0, 80)
    slen = rng.choice([0, 1, 16, 64]) if i < 10 else rng.randint(0, 48)
    iters = rng.choice([1, 2, 10, 50, 200]) if i < 10 else rng.randint(1, 250)
    dklen = rng.choice([1, 16, 31, 32, 33, 64, 80]) if i < 10 else rng.randint(1, 80)
    pw = rng.randbytes(plen)
    salt = rng.randbytes(slen)
    got = subprocess.check_output([cli, "pbkdf2", pw.hex(), salt.hex(), str(iters), str(dklen)], text=True).strip()
    exp = hashlib.pbkdf2_hmac("sha256", pw, salt, iters, dklen).hex()
    assert got == exp, f"PBKDF2 mismatch plen={plen} slen={slen} c={iters} dk={dklen}: got={got} exp={exp}"

# 150 casos Base64
for i in range(100):
    ln = rng.randint(0, 1024)
    data = rng.randbytes(ln)
    got_enc = subprocess.check_output([cli, "b64enc", data.hex()], text=True).strip()
    exp_enc = base64.b64encode(data).decode("ascii")
    assert got_enc == exp_enc
    got_dec = subprocess.check_output([cli, "b64dec", got_enc], text=True).strip()
    assert got_dec == data.hex()

for i in range(50):
    bad = "".join(rng.choices("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=!@#$", k=rng.randint(1, 24)))
    got_dec = subprocess.check_output([cli, "b64dec", bad], text=True).strip()
    try:
        exp_bytes = base64.b64decode(bad, validate=True)
        if got_dec != "ERR":
            assert got_dec == exp_bytes.hex()
    except Exception:
        assert got_dec == "ERR", f"B64dec failed to reject {bad!r}"

print("[PASS] 550/550 casos base OK! Ejecutando 100 casos AEAD ChaCha20-Poly1305...")

from cryptography.hazmat.primitives.ciphers.aead import ChaCha20Poly1305
for i in range(100):
    k = rng.randbytes(32)
    n = rng.randbytes(12)
    alen = rng.choice([0, 1, 15, 16, 17, 32]) if i < 20 else rng.randint(0, 64)
    plen = rng.choice([0, 1, 15, 16, 17, 63, 64, 65]) if i < 20 else rng.randint(0, 512)
    aad = rng.randbytes(alen)
    pt = rng.randbytes(plen)
    got_enc = subprocess.check_output([cli, "aead_enc", k.hex(), n.hex(), aad.hex(), pt.hex()], text=True).rstrip("\r\n")
    got_ct, got_tag = got_enc.split(" ")
    exp = ChaCha20Poly1305(k).encrypt(n, pt, aad)
    assert got_ct == exp[:-16].hex() and got_tag == exp[-16:].hex(), f"AEAD enc mismatch len={plen}"
    got_dec = subprocess.check_output([cli, "aead_dec", k.hex(), n.hex(), aad.hex(), got_ct, got_tag], text=True).strip()
    assert got_dec == pt.hex(), f"AEAD dec mismatch len={plen}"
    # Manipular 1 bit del tag -> debe rechazar
    bad_tag = bytes([exp[-16] ^ 1]) + exp[-15:]
    got_bad = subprocess.check_output([cli, "aead_dec", k.hex(), n.hex(), aad.hex(), got_ct, bad_tag.hex()], text=True).strip()
    assert got_bad == "ERR", f"AEAD failed to reject tampered tag"

print("[PASS] 650/650 casos de fuzzing diferencial vs OpenSSL/cryptography OK!")
PY
