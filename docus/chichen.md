# Códice `chichen` (Red TCP, UDP, DNS, TLS/HTTPS y reloj monotónico)

`chichen` implementa comunicación TCP/UDP nativa cliente-servidor, resolución DNS, timeouts y cliente HTTPS/TLS sin dependencias externas fuera de `libc` / `libssl` (Linux) y `ws2_32.dll` (Windows).

## Backends disponibles

| Módulo | Plataforma | Tecnología | Auto-enlazado (`./xochi`) |
| --- | --- | --- | --- |
| `chichen.red` | Linux (`linux-x64`) | POSIX sockets (`libc`), `getaddrinfo`, `clock_gettime` | `-lc` |
| `chichen.red_win` | Windows (`windows-x64`) | Winsock2 (`ws2_32`) + `GetTickCount64` (`kernel32`) | `-lws2_32` |
| `chichen.tls` | Linux (`linux-x64`) | Cliente HTTPS/TLS sobre OpenSSL (`libssl`) | `-lssl -lc` |

---

## API pública (`chichen.red` y `chichen.red_win`)

| Función | Firma | Descripción |
| --- | --- | --- |
| `iniciar` | `iniciar() -> logico` | Inicializa la pila de red (`WSAStartup` en Windows; no-op en Linux) |
| `finalizar` | `finalizar()` | Libera la pila de red (`WSACleanup` en Windows; no-op en Linux) |
| `escuchar` | `escuchar(puerto: ent64) -> ent64` | Crea socket TCP con `SO_REUSEADDR`, enlaza `0.0.0.0:puerto` y escucha; `-1` si falla |
| `aceptar` | `aceptar(servidor: ent64) -> ent64` | Acepta una conexión entrante y devuelve el descriptor del cliente |
| `conectar` | `conectar(ip: texto, puerto: ent64) -> ent64` | Conecta por TCP a una dirección IPv4 `a.b.c.d` y puerto; `-1` si falla |
| `enviar` | `enviar(sock: ent64, datos: texto, lon: ent64) -> ent64` | Envía `lon` bytes; devuelve bytes enviados o `-1` |
| `enviar_texto` | `enviar_texto(sock: ent64, s: texto) -> ent64` | Envía una cadena terminada en `\0` completa |
| `recibir` | `recibir(sock: ent64, buf: puntero carac, max_bytes: ent64) -> ent64` | Recibe hasta `max_bytes - 1` bytes y agrega `'\0'` al final |
| `cerrar` | `cerrar(sock: ent64)` | Cierra el socket |
| `establecer_timeout` | `establecer_timeout(sock: ent64, ms: ent64) -> logico` | Configura timeout de lectura/escritura (`SO_RCVTIMEO`/`SO_SNDTIMEO`) |
| `udp_abrir` | `udp_abrir(puerto: ent64) -> ent64` | Abre socket UDP (si `puerto > 0`, hace `bind`) |
| `udp_enviar` | `udp_enviar(sock: ent64, ip: texto, puerto: ent64, datos: texto, lon: ent64) -> ent64` | Envía datagrama UDP |
| `udp_enviar_texto` | `udp_enviar_texto(sock: ent64, ip: texto, puerto: ent64, s: texto) -> ent64` | Envía texto por UDP |
| `udp_recibir` | `udp_recibir(sock: ent64, buf: puntero carac, max_bytes: ent64) -> ent64` | Recibe datagrama UDP y agrega `'\0'` |
| `resolver` | `resolver(host: texto, ip_out: puntero carac) -> logico` | Resuelve un nombre de dominio a IPv4 `"a.b.c.d"` vía DNS |
| `ahora_ms` | `ahora_ms() -> ent64` | Reloj monotónico en milisegundos |

---

## API pública (`chichen.tls`)

| Función | Firma | Descripción |
| --- | --- | --- |
| `conectar` | `tls.conectar(host: texto, puerto: ent64) -> ent64` | Conecta por TCP+TLS con SNI (`0` si falla) |
| `enviar_texto` | `tls.enviar_texto(con: ent64, s: texto) -> ent64` | Envía datos cifrados por TLS |
| `recibir` | `tls.recibir(con: ent64, buf: puntero carac, max_bytes: ent64) -> ent64` | Lee datos descifrados |
| `cerrar` | `tls.cerrar(con: ent64)` | Cierra sesión TLS y descriptor TCP |
| `https_get` | `tls.https_get(host: texto, ruta: texto, buf: puntero carac, max_bytes: ent64) -> ent64` | Realiza una petición `GET` HTTPS completa |

---

## Ejemplo cliente TCP + DNS (`chichen.red`)

```hu
códice<tenoch.consola>;
códice<chichen.red>;

función principal() -> ent64:
    red.iniciar();
    variable ip: carac[64];
    si !red.resolver("example.com", dir(ip)):
        retornar 1;

    variable t0: ent64 = red.ahora_ms();
    variable s: ent64 = red.conectar(dir(ip), 443);
    variable t1: ent64 = red.ahora_ms();

    si s >= 0:
        consola.escribir("Conectado en ms: ");
        consola.escribir_ent(t1 - t0);
        consola.escribir("\n");
        red.cerrar(s);

    red.finalizar();
    retornar 0;
```

Ver ejemplos completos: [33_red_chichen.hu](../ejemplos/33_red_chichen.hu) y [34_ping_https.hu](../ejemplos/34_ping_https.hu).
