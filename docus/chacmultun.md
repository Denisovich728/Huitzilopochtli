# Diseño del códice `chacmultun` (Multihilos y sincronización)

Estado: **En uso** (implementado en `chacmultun/hilos.hu` y `chacmultun/hilos_win.hu`).

## Objetivo

Proveer hilos nativos del sistema operativo y candados (*mutex*) en puro `.hu` mediante FFI (`externa funcion`), sin dependencias externas fuera de `libc` (Linux) y `kernel32.dll` (Windows), manteniendo una API idéntica en ambas plataformas.

## Módulos

- `chacmultun/hilos.hu` (`códice<chacmultun.hilos>;`): implementación Linux sobre `pthread` (`libc` en glibc moderna integra `pthread_create`, `pthread_join`, `pthread_mutex_*`).
- `chacmultun/hilos_win.hu` (`códice<chacmultun.hilos_win>;`): implementación Windows sobre `kernel32` (`CreateThread`, `WaitForSingleObject`, `CloseHandle`, `InitializeCriticalSection`, `EnterCriticalSection`, `LeaveCriticalSection`, `DeleteCriticalSection`, `GetSystemInfo`).

## API pública unificada

```hu
# Hilos
publico funcion lanzar(fn: funcion(puntero nat8) -> ent64, arg: puntero nat8) -> ent64;
publico funcion esperar(hilo: ent64) -> ent64;
publico funcion nucleos() -> ent64;

# Candados (mutex)
publico funcion crear_candado() -> puntero nat8;
publico funcion bloquear(candado: puntero nat8);
publico funcion desbloquear(candado: puntero nat8);
publico funcion destruir_candado(candado: puntero nat8);
```

### Detalles de implementación y ABI

1. **Puntero a función como punto de entrada:**
   - En Huitzilopochtli, `funcion(puntero nat8) -> ent64` genera código compatible con `void *(*)(void *)` en SysV AMD64 (Linux) y `LPTHREAD_START_ROUTINE` (`DWORD WINAPI (*)(LPVOID)`) en Win64.
2. **Candados en memoria (`tenoch.memoria`):**
   - Linux x86-64: `pthread_mutex_t` ocupa `40` bytes; se reserva con `memoria.creaarena(64)` y se inicializa con `pthread_mutex_init(ptr, nulo)`.
   - Windows x64: `CRITICAL_SECTION` ocupa `40` bytes; se reserva con `memoria.creaarena(64)` y se inicializa con `InitializeCriticalSection(ptr)`.
3. **Detección de núcleos (`nucleos()`):**
   - Linux: `sysconf(84)` (`_SC_NPROCESSORS_ONLN`).
   - Windows: `GetSystemInfo(dir(si))` leyendo `dwNumberOfProcessors` (offset `32`, 32 bits).
4. **Auto-enlazado en `xochi`:**
   - `chacmultun.hilos` en `linux-x64` enlaza `-lc` (y `-lpthread` si la glibc es anterior a 2.34).
   - `chacmultun.hilos_win` en `windows-x64` solo requiere `kernel32.dll` (ya incluido por defecto).

## Plan de pruebas

- `ejemplos/41_hilos_chacmultun.hu`: lanzar 4 hilos trabajadores que acumulen sumas parciales protegidas con un candado, esperar con `esperar()` y verificar que el total y `nucleos() >= 1` coincidan en Linux y Windows (Wine).
