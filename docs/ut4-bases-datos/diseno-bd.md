---
title: UT4 — Diseño de bases de datos
---

# Diseño de bases de datos

Antes de construir una casa se hacen los planos. Con una base de datos pasa lo mismo: primero se **diseña** sobre papel (o en un diagrama) y después se **crea** en el SGBD. Un error de diseño se arrastra a todas las tablas y a todas las consultas.

## Índice {#indice}

1. [Las fases del diseño](#las-fases-del-diseno)
2. [El modelo entidad-relación](#el-modelo-entidad-relacion)
3. [Cardinalidad: 1:1, 1:N y N:M](#cardinalidad-11-1n-y-nm)
4. [Diagramas entidad-relación con Mermaid](#diagramas-entidad-relacion-con-mermaid)
5. [Del diagrama a las tablas](#del-diagrama-a-las-tablas)
6. [La clave ajena y la integridad referencial](#la-clave-ajena-y-la-integridad-referencial)
7. [Ejemplo completo: la Liga del recreo](#ejemplo-completo-la-liga-del-recreo)
8. [Reglas de un buen diseño](#reglas-de-un-buen-diseno)
9. [Errores frecuentes](#errores-frecuentes)

---

## Las fases del diseño {#las-fases-del-diseno}

| Fase | Qué se hace | Resultado |
|---|---|---|
| 1. **Análisis** | Entender qué hay que guardar: leer el enunciado, preguntar a quien la va a usar | Una descripción del problema |
| 2. **Diseño conceptual** | Identificar entidades, atributos y relaciones | El **diagrama entidad-relación** |
| 3. **Diseño lógico** | Pasar el diagrama a tablas, campos y claves | El **modelo relacional** |
| 4. **Creación** | Escribir las tablas en el SGBD | La base de datos (en enero, con SQL) |

Un truco para la fase 1: en el enunciado, los **sustantivos** suelen ser entidades o atributos, y los **verbos**, relaciones.

> «La liga tiene **equipos**. Cada equipo tiene un **nombre** y un **curso**, y **está formado por** varios **jugadores**.»

## El modelo entidad-relación {#el-modelo-entidad-relacion}

El **modelo entidad-relación** (E-R) describe el problema con tres piezas:

| Pieza | Qué es | Ejemplo |
|---|---|---|
| **Entidad** | Una cosa, persona o hecho del que queremos guardar datos | Equipo, Jugador |
| **Atributo** | Una característica de una entidad | El nombre y el curso del equipo |
| **Identificador** | El atributo que distingue a cada elemento de los demás. Será la clave primaria | El `id` del equipo |
| **Relación** | La conexión entre dos entidades | Un equipo **tiene** jugadores |

Una entidad se nombra en **singular** (Equipo, no Equipos) y una relación, con un **verbo** (tiene, juega, marca).

## Cardinalidad: 1:1, 1:N y N:M {#cardinalidad-11-1n-y-nm}

La **cardinalidad** dice **cuántos** elementos de una entidad se relacionan con cuántos de la otra. Para averiguarla, haz la pregunta **en los dos sentidos**:

- ¿Un equipo cuántos jugadores tiene? **Muchos.**
- ¿Un jugador en cuántos equipos juega? **Uno.**
- Entonces, Equipo–Jugador es **1:N** (uno a muchos).

| Tipo | Significa | Ejemplo |
|---|---|---|
| **1:1** (uno a uno) | A cada elemento de A le corresponde uno de B, y al revés | Un instituto tiene un director; un director dirige un instituto |
| **1:N** (uno a muchos) | Un elemento de A se relaciona con muchos de B, pero cada uno de B con un solo A | Un equipo tiene muchos jugadores; un jugador es de un equipo |
| **N:M** (muchos a muchos) | Muchos de A con muchos de B | Un jugador marca en muchos partidos; en un partido marcan muchos jugadores |

La más habitual es la **1:N**. La **1:1** es rara: muchas veces las dos entidades se pueden juntar en una.

## Diagramas entidad-relación con Mermaid {#diagramas-entidad-relacion-con-mermaid}

**Mermaid** dibuja diagramas a partir de texto. GitHub lo entiende: si escribes un bloque de código `mermaid` en un archivo `.md` o en el `README.md`, GitHub muestra el dibujo. Para verlo mientras lo escribes, pega el código en [mermaid.live](https://mermaid.live).

Este es el código de la relación Equipo–Jugador:

```text
erDiagram
  EQUIPO ||--o{ JUGADOR : "tiene"
  EQUIPO {
    int id PK
    text nombre
    text curso
  }
  JUGADOR {
    int id PK
    text nombre
    int dorsal
  }
```

Y este es el diagrama que dibuja:

```mermaid
erDiagram
  EQUIPO ||--o{ JUGADOR : "tiene"
  EQUIPO {
    int id PK
    text nombre
    text curso
  }
  JUGADOR {
    int id PK
    text nombre
    int dorsal
  }
```

Cómo se lee:

- `erDiagram` en la primera línea indica que es un diagrama entidad-relación.
- Cada entidad va en **mayúsculas, sin tildes ni espacios**, y sus atributos entre llaves: primero el tipo y luego el nombre. `PK` marca el identificador y `FK`, una clave ajena.
- La relación se escribe `ENTIDAD1 símbolos ENTIDAD2 : "verbo"`. Los símbolos indican la cardinalidad de cada lado:

```text
Lado izquierdo   Lado derecho   Significa
     ||               ||        exactamente uno
     |o               o|        cero o uno
     }|               |{        uno o muchos
     }o               o{        cero o muchos
```

`EQUIPO ||--o{ JUGADOR` se lee: «cada jugador es de **exactamente un** equipo, y un equipo tiene **cero o muchos** jugadores». Una relación N:M se escribe `}o--o{`.

## Del diagrama a las tablas {#del-diagrama-a-las-tablas}

El diagrama se convierte en tablas con cuatro reglas:

| Regla | Cómo se hace |
|---|---|
| **Cada entidad → una tabla** | Sus atributos son los campos, y el identificador, la clave primaria. La tabla se nombra en plural y en minúsculas: `equipos` |
| **Relación 1:N → clave ajena en el lado N** | La tabla del lado «muchos» recibe un campo con el `id` del lado «uno»: `jugadores.equipo_id` |
| **Relación N:M → tabla intermedia** | Se crea una tabla nueva con las claves ajenas de las dos entidades, más los atributos propios de la relación |
| **Relación 1:1 → clave ajena única** | Una de las dos tablas recibe la clave ajena de la otra, sin que se pueda repetir |

Ejemplo de N:M: en una aplicación de música, una **lista** tiene muchas **canciones** y una canción está en muchas listas. Se crea la tabla intermedia `listas_canciones`, que además guarda en qué posición va cada canción:

| lista_id | cancion_id | posicion |
|---|---|---|
| 1 | 14 | 1 |
| 1 | 3 | 2 |
| 2 | 14 | 1 |

La canción 14 está en las listas 1 y 2, y la lista 1 tiene las canciones 14 y 3.

## La clave ajena y la integridad referencial {#la-clave-ajena-y-la-integridad-referencial}

Una **clave ajena** (*foreign key*, **FK**) es un campo que guarda la **clave primaria de otra tabla**. Es lo que une las tablas.

```sql
CREATE TABLE jugadores (
  id         INTEGER PRIMARY KEY,
  nombre     TEXT    NOT NULL,
  equipo_id  INTEGER NOT NULL REFERENCES equipos (id)   -- clave ajena
);
```

`REFERENCES equipos (id)` le dice al SGBD que `equipo_id` tiene que ser un `id` que **exista** en `equipos`. Esto se llama **integridad referencial**, y evita, por ejemplo:

- Apuntar a un jugador a un equipo que no existe (`equipo_id = 47`).
- Borrar un equipo que todavía tiene jugadores, dejándolos «huérfanos».

Por costumbre, la clave ajena se llama como la tabla a la que apunta, en singular y con `_id`: `equipo_id`, `partido_id`, `jugador_id`.

## Ejemplo completo: la Liga del recreo {#ejemplo-completo-la-liga-del-recreo}

**Enunciado.** La liga de fútbol sala del recreo tiene **equipos**, cada uno de un curso y con un color de camiseta. Cada equipo está formado por varios **jugadores**, de los que se guarda su nombre, su dorsal y su posición. Los equipos juegan **partidos**, siempre uno como local y otro como visitante, en una jornada y una fecha. En cada partido se apuntan los **goles**: quién los marca y en qué minuto.

**Diseño conceptual.** Marcar un gol es una relación N:M entre Jugador y Partido: un jugador marca en muchos partidos y en un partido marcan muchos jugadores. Además, la relación tiene un atributo propio: el minuto.

```mermaid
erDiagram
  EQUIPO ||--o{ JUGADOR : "tiene"
  EQUIPO ||--o{ PARTIDO : "juega como local"
  EQUIPO ||--o{ PARTIDO : "juega como visitante"
  JUGADOR }o--o{ PARTIDO : "marca gol en"
```

**Diseño lógico.** La relación N:M se convierte en la tabla intermedia `goles`, con el minuto como campo propio. Partido tiene **dos** claves ajenas a Equipo, una por cada relación.

```mermaid
erDiagram
  EQUIPOS ||--o{ JUGADORES : "tiene"
  EQUIPOS ||--o{ PARTIDOS : "juega como local"
  EQUIPOS ||--o{ PARTIDOS : "juega como visitante"
  JUGADORES ||--o{ GOLES : "marca"
  PARTIDOS ||--o{ GOLES : "tiene"
  EQUIPOS {
    int id PK
    text nombre
    text curso
    text color
  }
  JUGADORES {
    int id PK
    text nombre
    int dorsal
    text posicion
    int equipo_id FK
  }
  PARTIDOS {
    int id PK
    int jornada
    text fecha
    int local_id FK
    int visitante_id FK
    int goles_local
    int goles_visitante
  }
  GOLES {
    int id PK
    int partido_id FK
    int jugador_id FK
    int minuto
  }
```

Así queda en tablas, con las claves:

| Tabla | Clave primaria | Claves ajenas | Otros campos |
|---|---|---|---|
| `equipos` | `id` | — | `nombre`, `curso`, `color` |
| `jugadores` | `id` | `equipo_id` → `equipos` | `nombre`, `dorsal`, `posicion` |
| `partidos` | `id` | `local_id` → `equipos`, `visitante_id` → `equipos` | `jornada`, `fecha`, `goles_local`, `goles_visitante` |
| `goles` | `id` | `partido_id` → `partidos`, `jugador_id` → `jugadores` | `minuto` |

Es exactamente la estructura de [`liga.db`](liga.db).

> **Una decisión de diseño.** El marcador (`goles_local` y `goles_visitante`) se podría calcular contando los goles de cada equipo en la tabla `goles`. Se guarda también en `partidos` para que las consultas sean más sencillas, a cambio de algo: si se apunta un gol nuevo, hay que actualizar también el marcador.

## Reglas de un buen diseño {#reglas-de-un-buen-diseno}

- **Una tabla, un tema.** Los datos del equipo van en `equipos`, no repetidos en cada jugador.
- **Cada dato, una sola vez.** Si un dato aparece repetido en muchas filas, probablemente pide su propia tabla.
- **Un valor por campo.** Nada de `telefonos: '600111222, 611333444'`: si puede haber varios, van en otra tabla.
- **Campos con el tipo adecuado.** Números como `INTEGER` o `REAL`, fechas como `'AAAA-MM-DD'`.
- **Nombres claros y sin sorpresas:** en minúsculas, sin tildes ni espacios, con guion bajo (`goles_local`). Tablas en plural; claves ajenas en singular con `_id`.
- **Nada de datos personales reales** en las bases de datos de clase: usa datos inventados o abiertos.

---

## Errores frecuentes {#errores-frecuentes}

- **Mirar la cardinalidad en un solo sentido.** Pregunta siempre en los dos: «¿un A cuántos B?» y «¿un B cuántos A?».
- **Poner la clave ajena en el lado equivocado.** En una relación 1:N, la clave ajena va en el lado **N**: es el jugador el que guarda su `equipo_id`, no el equipo una lista de jugadores.
- **Resolver una N:M con una clave ajena.** Una N:M **siempre** necesita una tabla intermedia.
- **Olvidar los atributos de la relación.** El minuto no es del jugador ni del partido: es del gol. Va en la tabla intermedia.
- **Confundir entidad y atributo.** Si de algo quieres guardar varios datos (el equipo: nombre, curso, color), es una entidad; si es un solo dato (el dorsal), es un atributo.
- **Escribir tildes, espacios o ñ en Mermaid.** Los nombres de entidades y atributos van sin ellos (`POSICION`, `ANIO`). Las tildes solo pueden ir en el verbo, entre comillas.
- **Olvidar `erDiagram`** en la primera línea del bloque Mermaid: sin ella, no se dibuja nada.

---

[⬅ Volver a UT4](index.md) · [Qué es una base de datos](bases-datos.md) · [SQLite en Visual Studio Code](instalacion-sqlite.md) · [Diseño de bases de datos](diseno-bd.md) · [Prácticas de bases de datos](practicas-bd.md)
