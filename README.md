
# Ensamblador RV32I desarrollado en Python

Este proyecto consiste en la implementación de un ensamblador para la arquitectura **RISC-V RV32I**, construido en Python. Su función principal es transformar código escrito en ensamblador RISC-V en su equivalente en **formato binario de 32 bits** y **formato hexadecimal**.

# Organización del proyecto

El proyecto está dividido en varios módulos principales:

## assembler.py

Es el archivo encargado de coordinar todo el proceso de ensamblado. Sus funciones principales son:

* Leer el archivo fuente con extensión `.asm`.
* Ejecutar un ensamblado en **dos etapas**:

  * En la primera etapa identifica etiquetas y directivas, almacenándolas en una tabla.
  * En la segunda etapa traduce cada instrucción a su representación binaria y hexadecimal.
* Generar como resultado los archivos de salida correspondientes (`.bin` y `.hex`).
* Utilizar la gramática y los diccionarios definidos en los demás módulos para realizar la traducción.

## diccionarios.py

Este archivo contiene la información estructural necesaria para codificar instrucciones:

* Tablas de instrucciones organizadas por formato (**R, I, S, B, U y J**) con sus respectivos campos:

  * opcode
  * funct3
  * funct7
* Correspondencias entre registros en formato **ABI** y registros numéricos (`x0` a `x31`).
* Implementación de varias **pseudoinstrucciones** que no requieren acceso a memoria.

## rv32i_grammar.py

Define la gramática del lenguaje ensamblador mediante la librería **SLY**.

Incluye dos componentes principales:

**Lexer (analizador léxico)**

Se encarga de reconocer:

* instrucciones
* registros
* números
* etiquetas
* directivas del ensamblador

**Parser (analizador sintáctico)**

Construye el árbol sintáctico del programa (AST) y permite interpretar correctamente:

* instrucciones tipo R
* instrucciones tipo I
* instrucciones tipo S
* instrucciones tipo B
* instrucciones tipo U
* instrucciones tipo J
* instrucciones especiales como `ecall` y `ebreak`

# Instalación

Para utilizar el ensamblador:

1. Descarga o clona el repositorio del proyecto.
2. Instala la dependencia necesaria ejecutando:

```bash
pip install sly
```

# Ejecución

Para ensamblar un archivo utiliza el siguiente comando:

```bash
python assembler.py <archivo_entrada.asm> <archivo_salida.bin> <archivo_salida.hex>
```

Ejemplo de uso:

```bash
python assembler.py program.asm program.bin program.hex
```

Donde:

* `program.asm` corresponde al archivo fuente en ensamblador
* `program.bin` contiene la salida en código binario de 32 bits
* `program.hex` contiene la salida en representación hexadecimal

Al finalizar el proceso aparecerá el mensaje:

```
Ensamblado completado.
- Binario: program.bin
- Hexadecimal: program.hex
```

# Características principales

Entre las capacidades más importantes del ensamblador se encuentran:

* Compatibilidad con el conjunto de instrucciones **RV32I**.
* Conversión automática de diversas **pseudoinstrucciones** en instrucciones nativas equivalentes.
* Verificación de rangos válidos para los valores inmediatos según el formato de instrucción.
* Resolución correcta de etiquetas y saltos mediante un proceso de ensamblado en dos fases.
* Generación de archivos de salida tanto en **binario** como en **hexadecimal**.

Presentado por
Santiago Orjuela
Juan Jose Quintero
