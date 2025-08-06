# Cambios para compatibilidad ARM64 en torrentcheck.c

## Cambios realizados:

### 1. Inclusión de headers más compatible
- Se modificó la inclusión de `malloc.h` para que no se incluya en sistemas ARM64 y macOS donde no es necesario
- Se añadieron guardas para `__aarch64__` y `__APPLE__`

### 2. Definición mejorada de tipos INT64
- Se añadió detección automática de arquitecturas de 64 bits incluyendo ARM64 (`__aarch64__`)
- Se usa `long long` para ARM64 y otras arquitecturas de 64 bits para garantizar compatibilidad

### 3. Funciones de archivo de 64 bits
- Se añadió detección automática para usar `fseeko`/`ftello` en arquitecturas de 64 bits
- Se priorizan las funciones estándar POSIX sobre las extensiones específicas de GNU

### 4. Prototipos de funciones
- Se añadieron prototipos de funciones para resolver errores de compilación
- Esto mejora la compatibilidad con compiladores modernos

### 5. Instrucciones de compilación actualizadas
- Se añadió documentación específica para ARM64
- Se creó un Makefile que detecta automáticamente la arquitectura

## Comando de compilación para ARM64:
```bash
gcc -O -D_FILE_OFFSET_BITS=64 torrentcheck.c sha1.c -o torrentcheck
```

## Usando el Makefile:
```bash
make clean && make
```

## Cross-compilación para ARM64 (si tienes el cross-compiler):
```bash
make cross-arm64
```

Los cambios mantienen la compatibilidad con x86-64 mientras añaden soporte completo para ARM64.
