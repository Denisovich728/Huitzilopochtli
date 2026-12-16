# Comandos por bautizar — Xochiquetzal (`xochi`) y Tenoch

Aquí tienes todos los nuevos comportamientos que vamos a construir. Escribe el nombre que quieras debajo de cada `> Nombre:` (sin acentos ni `ñ` para mantener compatibilidad 100% ASCII en código/terminal).

---

## 1. Nuevos subcomandos del CLI `xochi`

**1.1 Inicializar un proyecto nuevo `.hu`**
Crea la estructura base de un proyecto (`docus/`, `src/principal.hu`, `pruebas/`) listo para compilar.
> Nombre: creemos

**1.2 Limpiar archivos temporales y binarios**
Borra objetos `.o`/`.obj`, ensamblados temporales `.asm` y binarios compilados de prueba.
> Nombre: limpiemos

**1.3 Formatear código `.hu`**
Reordena automáticamente la sangría a 4 espacios consistentes, espacios en operadores y `;` sin tocar lógica.
> Nombre: formateemos

**1.4 Mostrar árbol de dependencias `codice<...>`**
Analiza qué archivos y módulos `tenoch` / locales importa un programa y qué símbolos sobrevivirían a La Purga.
> Nombre: mostremos

**1.5 Compilar en modo depuración**
Compila activando `--verificar-limites` en arreglos y tabla compacta de `traceback` para desarrollo seguro.
> Nombre: depuremos

**1.6 Compilar para ambos sistemas a la vez**
Genera simultáneamente el binario `linux-x64` (ELF) y `windows-x64` (PE `.exe`) en una sola corrida.
> Nombre: gemelos

**1.7 Inspeccionar etapas internas (AST / IR / ASM)**
Muestra paso a paso el árbol sintáctico, la IR SSA y el ensamblador final de un archivo `.hu`.
> Nombre: observemos

**1.8 Empaquetar una librería o códice reutilizable**
Prepara un módulo `.hu` propio para ser importado con `codice<...>` desde otros proyectos.
> Nombre: empaquemos

---

## 2. Funciones de `tenoch.archivo` (lectura/escritura en disco)

**2.1 Leer un archivo completo a memoria / arena**
> Nombre: leelo

**2.2 Escribir o sobrescribir un archivo completo en disco**
> Nombre: escribelo

**2.3 Verificar si un archivo existe**
> Nombre: verificalo

**2.4 Borrar un archivo del disco**
> Nombre: borralo

---

## 3. Funciones de `tenoch.sistema` (SO y argumentos)

**3.1 Obtener cantidad de argumentos de línea de comandos (`argc`)**
> Nombre: queargumentos

**3.2 Obtener el argumento `i` (`argv[i]`) como `texto`**
> Nombre: cualargumento

**3.3 Terminar el proceso inmediatamente con código de salida**
> Nombre: terminalo

**3.4 Leer una variable de entorno del sistema**
> Nombre: quees

---

## 4. Funciones de `tenoch.memoria` (RAM, arenas y bloques)

**4.1 Crear/inicializar una arena dinámica de tamaño inicial**
> Nombre: creaarena

**4.2 Pedir `n` bytes dentro de una arena (O(1))**
> Nombre: damebytes

**4.3 Liberar toda una arena de golpe al sistema operativo**
> Nombre: terminaarena

**4.4 Reservar bloque manual del asignador propio**
> Nombre: damebloque

**4.5 Liberar bloque manual**
> Nombre: adiosbloque

**4.6 Copiar `n` bytes de origen a destino (`memcpy` rápido)**
> Nombre: copialoya

**4.7 Llenar `n` bytes con un valor (`memset` rápido)**
> Nombre: llenaloya

---

## 5. Funciones de `tenoch.texto` (cadenas sin longitud oculta)

**5.1 Calcular longitud de un `texto` hasta `\0`**
> Nombre: cuentaletra

**5.2 Comparar si dos `texto` son iguales**
> Nombre: comparaletra

**5.3 Buscar la primera aparición de un `carac` en un `texto`**
> Nombre: buscaletra

**5.4 Convertir un `ent64` a `texto` (en un buffer o arena)**
> Nombre: conviertealetra

**5.5 Convertir un `texto` a `ent64`**
> Nombre: convierteaent

---

## 6. Funciones de `tenoch.mate` (matemática extra)

**6.1 Raíz cuadrada (`sqrtsd` directo por hardware)**
> Nombre: raizcuadrada

**6.2 Valor absoluto (`ent64` / `real64`)**
> Nombre: leytlatoani

**6.3 Potencia (`base ^ exponente`)**
> Nombre: potencia

**6.4 Mínimo y máximo entre dos números**
> Nombre: minimo / maximo
