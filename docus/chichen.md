# Códice `chichen` (Red TCP, DNS y reloj monotónico)

`chichen` implementa comunicación TCP nativa cliente-servidor sin dependencias externas fuera de `libc` (Linux) y `ws2_32.dll` (Windows).

## Backends disponibles

| Módulo | Plataforma | Tecnología | Auto-enlazado (`./xochi`) |
| --- | --- | --- | --- |
| `chichen.red` | Linux (`linux-x64`) | POSIX sockets (`libc`), `getaddrinfo`, `clock_gettime` | `-lc` |
| `chichen.red_win` | Windows (`windows-x64`) | Winsock2 (`ws2_32`) | `-lws2_32` |

---

## API pública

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
| `resolver` *(Linux)* | `resolver(host: texto, ip_out: puntero carac) -> logico` | Resuelve un nombre de dominio a IPv4 `"a.b.c.d"` vía DNS |
| `ahora_ms` *(Linux)* | `ahora_ms() -> ent64` | Reloj monotónico en milisegundos (`CLOCK_MONOTONIC`) |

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
