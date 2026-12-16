---
title: UT4 — SQLite en Visual Studio Code
---

# SQLite en Visual Studio Code

Para trabajar con bases de datos no vas a instalar ningún programa nuevo: basta con una **extensión** de Visual Studio Code que abre los archivos `.db` de SQLite como si fueran una hoja de cálculo.

## Índice {#indice}

1. [Instalar la extensión SQLite3 Editor](#instalar-la-extension-sqlite3-editor)
2. [Preparar tu carpeta de trabajo](#preparar-tu-carpeta-de-trabajo)
3. [Abrir una base de datos](#abrir-una-base-de-datos)
4. [Ver el esquema de una tabla](#ver-el-esquema-de-una-tabla)
5. [Ejecutar tu primera consulta](#ejecutar-tu-primera-consulta)
6. [Crear una base de datos vacía](#crear-una-base-de-datos-vacia)
7. [Si no puedes instalar SQLite3 Editor](#si-no-puedes-instalar-sqlite3-editor)
8. [Errores frecuentes](#errores-frecuentes)

---

## 1. Instalar la extensión SQLite3 Editor {#instalar-la-extension-sqlite3-editor}

1. Abre Visual Studio Code.
2. Abre el panel de **Extensiones**: icono de los cuatro cuadrados de la barra lateral, o `Ctrl + Mayús + X`.
3. Busca **`SQLite3 Editor`**. Comprueba que el autor es **yy0931**: hay varias extensiones con nombres parecidos.
4. Pulsa **Instalar**.

Es como instalar Live Server en la UT1. No necesitas instalar SQLite aparte: la extensión ya lo lleva dentro.

## 2. Preparar tu carpeta de trabajo {#preparar-tu-carpeta-de-trabajo}

Tu repositorio de GitHub de la UT4 llegará en enero. Hasta entonces, trabaja en una carpeta que tengas siempre a mano, por ejemplo en **OneDrive**, para no perderla si cambias de ordenador:

```text
ut4-bases-datos/
└── practicas/
    ├── liga.db
    └── liga.sql
```

1. Crea la carpeta `ut4-bases-datos` y, dentro, la carpeta `practicas`.
2. Descarga en `practicas/` los dos archivos de la Liga del recreo:
   - [`liga.db`](liga.db): la base de datos.
   - [`liga.sql`](liga.sql): el código que la crea. Si el navegador lo muestra en pantalla en lugar de descargarlo, pulsa `Ctrl + S` para guardarlo.
3. En Visual Studio Code: **Archivo → Abrir carpeta…** y elige `ut4-bases-datos`.

> En enero copiarás el contenido de `practicas/` en tu repositorio, que tendrá la misma carpeta.

## 3. Abrir una base de datos {#abrir-una-base-de-datos}

Haz clic en **`liga.db`** en el explorador de Visual Studio Code. En lugar de un texto ilegible, SQLite3 Editor la abre con:

- Un **selector de tablas**: `equipos`, `jugadores`, `partidos` y `goles`.
- Los **datos** de la tabla elegida, en filas y columnas, como en una hoja de cálculo. Cada fila es un **registro** y cada columna, un **campo**.
- Un **editor de consultas** en la parte de abajo, para escribir SQL.

Cambia de tabla con el selector y fíjate en cuántos registros tiene cada una.

> **Cuidado:** los cambios que hagas en las celdas se guardan **en el momento** en el archivo `.db`. No hay `Ctrl + S` ni papelera. Si vas a hacer pruebas, hazlas en una copia (clic derecho sobre el archivo → **Copiar** y **Pegar**). Si estropeas `liga.db`, vuelve a descargarla.

## 4. Ver el esquema de una tabla {#ver-el-esquema-de-una-tabla}

El **esquema** es la definición de la tabla: sus campos, sus tipos y sus reglas. SQLite3 Editor lo muestra junto a los datos de la tabla. Este es el de `jugadores`:

```sql
CREATE TABLE jugadores (
  id         INTEGER PRIMARY KEY,
  nombre     TEXT    NOT NULL,
  dorsal     INTEGER NOT NULL CHECK (dorsal BETWEEN 1 AND 99),
  posicion   TEXT    NOT NULL CHECK (posicion IN ('portero', 'cierre', 'ala', 'pívot')),
  equipo_id  INTEGER NOT NULL REFERENCES equipos (id),
  UNIQUE (equipo_id, dorsal)
);
```

También puedes leer los esquemas de todas las tablas abriendo **`liga.sql`**: es un archivo de texto con el código que crea la base de datos y mete los datos. **`liga.sql` es el código; `liga.db` es el resultado.**

## 5. Ejecutar tu primera consulta {#ejecutar-tu-primera-consulta}

En el editor de consultas de la parte de abajo, elige la opción de consulta libre (*Custom Query*), escribe esto y ejecútalo con **`Mayús + Intro`**:

```sql
SELECT * FROM equipos;
```

> El botón ▶ de ejecutar no siempre responde. Usa el atajo de teclado `Mayús + Intro`, con el cursor dentro del editor de consultas.

El resultado son los 6 equipos de la liga. `SELECT *` significa «dame todos los campos» y `FROM equipos`, «de la tabla `equipos`». Prueba ahora:

```sql
SELECT nombre, dorsal FROM jugadores WHERE posicion = 'portero';
```

Verás el nombre y el dorsal de los 6 porteros. En enero aprenderás SQL a fondo; de momento, basta con que sepas dónde se escribe.

## 6. Crear una base de datos vacía {#crear-una-base-de-datos-vacia}

Un archivo vacío con la extensión `.db` es, para SQLite, una base de datos sin tablas.

1. En el explorador de Visual Studio Code, haz clic en **Nuevo archivo** dentro de `practicas/`.
2. Llámalo, por ejemplo, `pruebas.db`.
3. Haz clic en él: SQLite3 Editor lo abre como una base de datos vacía, lista para crear tablas.

Lo necesitarás en el [Ejercicio 2](practicas-bd.md#ejercicio-2).

## 7. Si no puedes instalar SQLite3 Editor {#si-no-puedes-instalar-sqlite3-editor}

Usa la extensión **SQLite**, del autor **alexcvzz**, que funciona con la paleta de comandos (`Ctrl + Mayús + P`):

| Para… | Comando |
|---|---|
| Abrir una base de datos y ver sus tablas | **SQLite: Open Database** y elige el `.db`. Aparece el panel **SQLITE EXPLORER** en la barra lateral |
| Escribir una consulta | **SQLite: New Query** |
| Ejecutarla | **SQLite: Run Query** |

Con esta extensión los datos no se editan como en una hoja de cálculo: todo se hace con SQL.

---

## Errores frecuentes {#errores-frecuentes}

- **Abrir el `.db` y ver símbolos raros.** La extensión no está instalada o no está activada. Instálala y vuelve a hacer clic en el archivo.
- **Instalar otra extensión parecida.** Comprueba el autor: **yy0931**.
- **Editar `liga.db` sin querer.** Los cambios se guardan al momento. Trabaja con una copia y, si la estropeas, descárgala otra vez.
- **Abrir el archivo suelto en lugar de la carpeta.** Abre siempre la carpeta `ut4-bases-datos` con **Archivo → Abrir carpeta…** para ver todos tus archivos.
- **Guardar `liga.sql` como `liga.sql.txt`.** Si el navegador añade `.txt`, cambia el nombre del archivo.
- **Pulsar ▶ y que no pase nada.** Ejecuta la consulta con `Mayús + Intro`, con el cursor dentro del editor de consultas.
- **Olvidar el punto y coma.** Cada instrucción SQL termina en `;`.

---

[⬅ Volver a UT4](index.md) · [Qué es una base de datos](bases-datos.md) · [SQLite en Visual Studio Code](instalacion-sqlite.md) · [Diseño de bases de datos](diseno-bd.md) · [Prácticas de bases de datos](practicas-bd.md)