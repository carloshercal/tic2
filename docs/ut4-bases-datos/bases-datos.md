---
title: UT4 — Qué es una base de datos
---

# Qué es una base de datos

## Índice {#indice}

1. [Base de datos](#base-de-datos)
2. [¿Y por qué no una hoja de cálculo?](#y-por-que-no-una-hoja-de-calculo)
3. [Sistemas gestores de bases de datos (SGBD)](#sistemas-gestores-de-bases-de-datos-sgbd)
4. [SQLite: una base de datos en un archivo](#sqlite-una-base-de-datos-en-un-archivo)
5. [Bases de datos relacionales y no relacionales](#bases-de-datos-relacionales-y-no-relacionales)
6. [El modelo relacional](#el-modelo-relacional)
7. [Tipos de datos en SQLite](#tipos-de-datos-en-sqlite)
8. [La clave primaria](#la-clave-primaria)
9. [El valor NULL](#el-valor-null)
10. [Errores frecuentes](#errores-frecuentes)

---

## Base de datos {#base-de-datos}

Una **base de datos** es un conjunto de datos **relacionados entre sí**, guardados de forma **organizada** para poder buscarlos, cambiarlos y combinarlos con rapidez.

Las usas a diario aunque no las veas:

| Servicio | Qué guarda su base de datos |
|---|---|
| Stilus | Alumnado, grupos, materias, notas y faltas |
| La biblioteca del instituto | Libros, ejemplares, socios y préstamos |
| Spotify | Canciones, artistas, álbumes, listas y lo que escucha cada usuario |
| Los contactos del móvil | Nombres, teléfonos, correos y fotos |
| La Liga del recreo | Equipos, jugadores, partidos y goles |

La clave está en la palabra **relacionados**: una nota no sirve de nada si no se sabe de qué alumno es y de qué materia. La base de datos guarda los datos **y** las relaciones entre ellos.

## ¿Y por qué no una hoja de cálculo? {#y-por-que-no-una-hoja-de-calculo}

Para una lista pequeña, una hoja de cálculo basta. El problema llega cuando los datos crecen y se relacionan. Mira esta hoja de goles de la Liga del recreo:

| Jugador | Equipo | Curso del equipo | Partido | Minuto |
|---|---|---|---|---|
| Mateo Rubio | Los Galácticos de 1ºA | 1º ESO A | Jornada 2 | 20 |
| Mateo Rubio | Los Galacticos 1ºA | 1º ESO A | Jornada 3 | 16 |
| Daniela Gil | Los Galácticos de 1ºA | 1º ESO B | Jornada 3 | 22 |

Tres goles y ya hay tres problemas:

- **Redundancia:** el equipo y el curso se repiten en cada gol. Si el equipo cambia de nombre, hay que cambiarlo en todas las filas.
- **Inconsistencia:** en la segunda fila falta la tilde y la palabra «de», y en la tercera el curso es otro. ¿Cuál es el bueno?
- **Sin reglas:** nada impide escribir «minuto 95» o un equipo que no existe.

Una base de datos bien diseñada guarda **cada dato una sola vez** (el equipo, en su tabla de equipos) y **comprueba** que lo que entra tiene sentido. Además, la pueden usar miles de personas a la vez sin pisarse.

## Sistemas gestores de bases de datos (SGBD) {#sistemas-gestores-de-bases-de-datos-sgbd}

Los datos se guardan en archivos, pero no los manejas directamente: lo hace un programa, el **sistema gestor de bases de datos** (**SGBD**, en inglés *DBMS*). Tú le pides algo y él se encarga del resto.

Un SGBD se ocupa de:

- **Guardar** los datos y **encontrarlos** rápido, aunque haya millones.
- Mantener la **integridad**: que los datos cumplan las reglas (no hay dos alumnos con el mismo identificador, no hay goles de jugadores que no existen…).
- La **seguridad**: quién puede ver o cambiar cada cosa, y las copias de seguridad.
- El **acceso simultáneo**: que muchos usuarios trabajen a la vez sin estropear los datos.

Casi todos se manejan con el mismo lenguaje, **SQL** (*Structured Query Language*). Esta línea le pide a cualquier SGBD los jugadores del equipo 3:

```sql
SELECT nombre, dorsal FROM jugadores WHERE equipo_id = 3;
```

Algunos SGBD conocidos:

| SGBD | Tipo | Cómo funciona | Dónde lo encuentras |
|---|---|---|---|
| **SQLite** | Relacional, libre | Un archivo, sin servidor | Móviles, navegadores, aplicaciones |
| **MySQL** / **MariaDB** | Relacional, libre | Servidor | Webs (WordPress, Moodle) |
| **PostgreSQL** | Relacional, libre | Servidor | Webs y empresas |
| **Microsoft Access** | Relacional, de pago | Un archivo, con ventanas | Pequeñas oficinas |
| **Oracle**, **SQL Server** | Relacional, de pago | Servidor | Bancos, grandes empresas |
| **MongoDB** | No relacional, libre | Servidor | Aplicaciones web y móviles |

## SQLite: una base de datos en un archivo {#sqlite-una-base-de-datos-en-un-archivo}

En esta unidad usaremos **SQLite**. Tiene tres ventajas para empezar:

- **Toda la base de datos es un solo archivo** (`liga.db`). Se copia, se sube a GitHub o se envía como cualquier otro archivo.
- **No hace falta instalar un servidor** ni configurar usuarios.
- Es el SGBD **más usado del mundo**: está dentro de tu móvil, de tu navegador y de muchas aplicaciones.

SQLite no es un programa que abras con un doble clic, sino una **biblioteca** (un **paquete** de código) que otros programas llevan dentro. Por eso la encuentras en WhatsApp, en Chrome o en Firefox, y por eso podrás usarla desde Python en la UT7 sin instalar nada. Para trabajar con ella en clase usaremos una extensión de Visual Studio Code: [SQLite en Visual Studio Code](instalacion-sqlite.md).

## Bases de datos relacionales y no relacionales {#bases-de-datos-relacionales-y-no-relacionales}

Una base de datos **relacional** guarda los datos en **tablas** con columnas fijas, y las relaciona mediante claves. Así se ve un jugador en la tabla `jugadores` de `liga.db`:

| id | nombre | dorsal | posicion | equipo_id |
|---|---|---|---|---|
| 3 | Mateo Rubio | 17 | ala | 1 |

Una base de datos **no relacional** (o **NoSQL**) guarda la información de otras formas. La más habitual son los **documentos** en formato **JSON**, que se escribe como los objetos de JavaScript. El mismo jugador en una base de datos de documentos, como MongoDB:

```json
{
  "nombre": "Mateo Rubio",
  "dorsal": 17,
  "posicion": "ala",
  "equipo": { "nombre": "Los Galácticos de 1ºA", "curso": "1º ESO A" },
  "goles": [ { "jornada": 2, "minuto": 20 }, { "jornada": 3, "minuto": 16 } ]
}
```

| | Relacional | No relacional (documentos) |
|---|---|---|
| Forma | Tablas con columnas fijas | Documentos flexibles: cada uno puede tener campos distintos |
| Relaciones | Con claves, sin repetir datos | Los datos relacionados suelen ir dentro del documento |
| Lenguaje | SQL | El de cada sistema |
| Ventaja | Integridad y consultas que combinan tablas | Rapidez y flexibilidad con muchísimos datos |
| Ejemplos | SQLite, MySQL, PostgreSQL | MongoDB, Firebase, Redis |

Fíjate en que, en el documento, los datos del equipo van **dentro** del jugador: si el equipo cambia de nombre, hay que cambiarlo en cada jugador. En la tabla solo hay un número (`equipo_id`) que apunta al equipo.

## El modelo relacional {#el-modelo-relacional}

En una base de datos relacional todo se guarda en **tablas**. Cada tabla trata de **una sola cosa**: equipos, jugadores, partidos…

Esta es la tabla `equipos` de `liga.db`:

| id | nombre | curso | color |
|---|---|---|---|
| 1 | Los Galácticos de 1ºA | 1º ESO A | azul |
| 2 | Tercera Planta FC | 2º ESO B | verde |
| 3 | Aula 12 | 3º ESO A | naranja |

| Término | Qué es | En la tabla `equipos` |
|---|---|---|
| **Tabla** (o relación) | El conjunto de datos sobre una misma cosa | `equipos` |
| **Registro** (fila o tupla) | Los datos de un elemento concreto | El equipo Aula 12 |
| **Campo** (columna o atributo) | Una característica que tienen todos los registros | `curso` |
| **Valor** | El dato de un campo en un registro | `3º ESO A` |
| **Tipo de dato** | La clase de valores que admite un campo | `curso` es texto |

Para ver cómo está definida una tabla (sus campos, tipos y reglas), se mira su **esquema**. Este es el de `equipos`:

```sql
CREATE TABLE equipos (
  id      INTEGER PRIMARY KEY,
  nombre  TEXT    NOT NULL UNIQUE,
  curso   TEXT    NOT NULL,
  color   TEXT
);
```

Aprenderás a escribirlo en enero. De momento, fíjate en que cada campo tiene un **nombre**, un **tipo** y, a veces, **reglas**: `NOT NULL` (no puede quedar vacío) y `UNIQUE` (no se puede repetir).

## Tipos de datos en SQLite {#tipos-de-datos-en-sqlite}

SQLite tiene muy pocos tipos:

| Tipo | Para qué | Ejemplos |
|---|---|---|
| `INTEGER` | Números enteros | `17`, `-3`, `2026` |
| `REAL` | Números con decimales | `7.5`, `3.14` (con **punto**, no coma) |
| `TEXT` | Texto, entre comillas simples | `'Aula 12'`, `'ala'` |
| `BLOB` | Datos binarios (una imagen, un archivo) | Casi no lo usaremos |

SQLite **no** tiene un tipo para fechas ni para verdadero/falso. Se resuelve así:

- **Fechas**: como `TEXT` con el formato `'AAAA-MM-DD'`, por ejemplo `'2026-11-04'`. En ese orden, al ordenar el texto, las fechas quedan en orden.
- **Sí/no**: como `INTEGER`, con `1` para sí y `0` para no.

```sql
-- Un partido: la fecha es texto en formato AAAA-MM-DD
fecha  TEXT  NOT NULL   -- '2026-11-04'
```

Elegir bien el tipo importa: si guardas la duración de una canción como texto `'3:45'`, no podrás sumar duraciones. Si la guardas en segundos (`225`, un `INTEGER`), sí.

## La clave primaria {#la-clave-primaria}

La **clave primaria** (*primary key*, **PK**) es el campo que **identifica cada registro sin posibilidad de error**. Cumple dos reglas:

- **Única:** no hay dos registros con el mismo valor.
- **Nunca vacía:** todos los registros la tienen.

El nombre no sirve como clave: puede haber dos jugadores que se llamen igual, y alguien puede cambiar de nombre. Por eso casi todas las tablas tienen un campo `id`, un número que no significa nada más que «el registro número tal».

```sql
CREATE TABLE jugadores (
  id      INTEGER PRIMARY KEY,   -- clave primaria: 1, 2, 3…
  nombre  TEXT    NOT NULL,
  dorsal  INTEGER NOT NULL
);
```

En SQLite, un campo `INTEGER PRIMARY KEY` se numera **solo** si no le das valor: 1, 2, 3…

Las claves sirven también para **relacionar** tablas. En `jugadores`, el campo `equipo_id` guarda el `id` de su equipo: es una **clave ajena** (*foreign key*, **FK**). La verás a fondo en [Diseño de bases de datos](diseno-bd.md).

## El valor NULL {#el-valor-null}

`NULL` significa **«sin valor»**, «no se sabe» o «no tiene». No es lo mismo que `0` ni que un texto vacío `''`:

| Valor de `color` | Significado |
|---|---|
| `'azul'` | El equipo juega de azul |
| `''` | Alguien ha escrito un texto vacío |
| `NULL` | No sabemos de qué color juega |

Los campos con `NOT NULL` no admiten `NULL`. Usa esa regla en todo lo que sea **obligatorio** (el nombre de un equipo) y deja sin ella lo **opcional** (su color).

```sql
nombre  TEXT  NOT NULL,   -- obligatorio
color   TEXT              -- opcional: puede ser NULL
```

---

## Errores frecuentes {#errores-frecuentes}

- **Confundir la base de datos con el SGBD.** `liga.db` es la base de datos (los datos). SQLite es el SGBD (el programa que los maneja).
- **Meter varias cosas en una tabla.** Si una tabla tiene datos de jugadores y de equipos mezclados, los datos se repetirán. Una tabla, un tema.
- **Usar el nombre como clave primaria.** Los nombres se repiten y cambian. Usa un `id`.
- **Escribir números con coma decimal.** En SQL es `7.5`, no `7,5`.
- **Guardar números como texto.** `'225'` entre comillas es texto: no se puede sumar ni ordenar como número.
- **Escribir fechas como `'4/11/2026'`.** Así no se ordenan bien. Usa siempre `'2026-11-04'`.
- **Pensar que `NULL` es cero.** `NULL` es «sin valor»: un equipo con `NULL` goles no es lo mismo que uno con 0 goles.
- **Usar comillas dobles para el texto.** En SQL el texto va entre comillas **simples**: `'Aula 12'`.

---

[⬅ Volver a UT4](index.md) · [Qué es una base de datos](bases-datos.md) · [SQLite en Visual Studio Code](instalacion-sqlite.md) · [Diseño de bases de datos](diseno-bd.md) · [Prácticas de bases de datos](practicas-bd.md)
