# Códice `tepexi` — Criptografía y seguridad

`tepexi` provee primitivas criptográficas puras en Huitzilopochtli (sin dependencias externas para hashing/MAC/KDF/Base64/AEAD) y acceso directo al CSPRNG del sistema operativo (`getrandom` en Linux, `BCryptGenRandom` en Windows).

## Módulos

### `tepexi.cripto`
```hu
codice<tepexi.cripto>;
```

| Función | Descripción |
|---|---|
| `cripto.sha256_bytes(datos, len, salida32)` | SHA-256 (FIPS 180-4) sobre búfer binario |
| `cripto.sha256_hex(datos, len, hex65)` | SHA-256 en hexadecimal minúsculas (`64` chars + `\0`) |
| `cripto.sha256_texto(s, hex65)` | SHA-256 de una cadena terminada en `\0` |
| `cripto.hmac_sha256(clave, clen, msg, mlen, salida32)` | HMAC-SHA256 (RFC 2104 / RFC 4231) |
| `cripto.hmac_sha256_hex(clave, clen, msg, mlen, hex65)` | HMAC-SHA256 en hexadecimal |
| `cripto.pbkdf2_hmac_sha256(pass, plen, sal, slen, iter, salida, dk_len)` | Derivación de llaves PBKDF2-HMAC-SHA256 (RFC 7914); devuelve `0` o `-1` |
| `cripto.base64_codificar(datos, len, salida)` | Codificador Base64 (RFC 4648) |
| `cripto.base64_decodificar(b64, salida, cap)` | Decodificador Base64 estricto (rechaza padding no canónico, caracteres inválidos o exceso de `cap`) |
| `cripto.igual_tiempo_constante(a, b, len)` | Comparación en tiempo constante (`1` si iguales, `0` si distintos) |
| `cripto.limpiar_seguro(buf, len)` | Sobrescribe memoria sensible con ceros + `mfence` |
| `cripto.bytes_a_hex(datos, len, hex_out)` | Convierte `len` bytes a hexadecimal |

### `tepexi.aead`
```hu
codice<tepexi.aead>;
```

| Función | Descripción |
|---|---|
| `aead.chacha20_xor(clave32, nonce12, ctr, in, len, out)` | Cifrado de flujo ChaCha20 (RFC 8439 §2.3–2.4) |
| `aead.poly1305_mac(clave32, msg, len, tag16)` | MAC Poly1305 en aritmética radix-$2^{26}$ (RFC 8439 §2.5) |
| `aead.aead_cifrar(clave32, nonce12, aad, alen, plano, len, cifrado, tag16)` | Cifrado autenticado ChaCha20-Poly1305 (RFC 8439 §2.8) |
| `aead.aead_descifrar(clave32, nonce12, aad, alen, cifrado, len, tag16, plano)` | Verifica el *tag* en tiempo constante antes de descifrar; limpia `plano` a ceros y devuelve `-1` si falla |

### `tepexi.azar` / `tepexi.azar_win`
```hu
codice<tepexi.azar>;      # Linux: getrandom (-lc automático en ./xochi)
codice<tepexi.azar_win>;  # Windows: BCryptGenRandom (-lbcrypt automático en ./xochi)
```
- `azar.llenar(buf, len) -> ent64`: llena `buf` con `len` bytes criptográficamente seguros (`0` en éxito, `-1` en error).

## Auditoría criptográfica
Ejecuta la batería completa (vectores NIST FIPS 180-4, RFC 4231, RFC 4648, RFC 7914, RFC 8439, pruebas de manipulación, CSPRNG estadístico y 650 casos de fuzzing diferencial contra OpenSSL):
```bash
./pruebas/auditoria_tepexi.sh
```
Ejemplo en [48_tepexi_cripto_aead.hu](file:///mnt/Ardent-Prayer/Proyecto%20Huitzilopochtli/ejemplos/48_tepexi_cripto_aead.hu).
