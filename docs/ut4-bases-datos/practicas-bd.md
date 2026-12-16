---
title: UT4 — Prácticas de bases de datos
---

# Prácticas de bases de datos

Los ejercicios van en orden de dificultad y siguen el orden de los apuntes:

| Ejercicio | Apuntes que necesitas |
|---|---|
| [1 — Explora la Liga del recreo](#ejercicio-1) | [Qué es una base de datos](bases-datos.md) y [SQLite en Visual Studio Code](instalacion-sqlite.md) |
| [2 — La radio del recreo](#ejercicio-2) | [Qué es una base de datos](bases-datos.md): modelo relacional, tipos de datos, clave primaria y `NULL` |
| [3 — Concurso de bandas](#ejercicio-3) | [Diseño de bases de datos](diseno-bd.md) |
| [Ampliación — El jurado](#ampliacion) (opcional) | [Diseño de bases de datos](diseno-bd.md): relaciones N:M |

> **Cómo entregar.** Guarda cada ejercicio en la carpeta `practicas/` con el nombre que indica. Hasta que tengas tu repositorio de la UT4, trabaja en la carpeta `ut4-bases-datos/practicas/` que preparaste en [SQLite en Visual Studio Code](instalacion-sqlite.md#preparar-tu-carpeta-de-trabajo). En enero la copiarás en el repositorio y harás `commit` y `push`.

---

## Ejercicio 1 — Explora la Liga del recreo {#ejercicio-1}

**Objetivo:** reconocer en una base de datos real sus tablas, registros, campos, tipos de datos y claves, y seguir las claves ajenas para relacionar datos de varias tablas.

**Enunciado**

1. Descarga `liga.db` y `liga.sql` en tu carpeta `practicas/` y abre `liga.db` con SQLite3 Editor, como se explica en [SQLite en Visual Studio Code](instalacion-sqlite.md).
2. Crea el archivo `ej01-explorar-liga.md` en `practicas/`.
3. Copia esta tabla y complétala con las cuatro tablas de la base de datos:

   ```markdown
   | Tabla | N.º de registros | N.º de campos | Clave primaria |
   |---|---|---|---|
   | equipos | | | |
   | jugadores | | | |
   | partidos | | | |
   | goles | | | |
   ```

4. Escribe los campos de la tabla `jugadores`, el tipo de cada uno y sus reglas (`NOT NULL`, `CHECK`, `UNIQUE`, `REFERENCES`). Explica con tus palabras qué impide cada regla. Las encontrarás en el esquema de la tabla o en `liga.sql`.
5. Responde a estas preguntas. En cada una, explica **qué tablas has mirado y en qué orden**:
   1. ¿Quién es el portero de **Aula 12** y qué dorsal lleva?
   2. ¿Qué partido se jugó el **4 de noviembre de 2026**? ¿Qué equipos jugaron, quién era el local y cuál fue el resultado?
   3. ¿Quién marcó el gol con `id` **30**? ¿De qué equipo es, en qué jornada fue y en qué minuto?
6. En la tabla `jugadores`, el equipo aparece como un número (`equipo_id`) y no con su nombre. Explica qué ventaja tiene. Piensa en qué pasaría si el equipo cambiara de nombre.
7. Escribe cómo sería el jugador con `id` **20** en una base de datos de documentos, en formato JSON, como el ejemplo de los apuntes. Incluye el nombre de su equipo dentro del documento.

**Resultado esperado:** un archivo Markdown con la tabla completa, la lista de campos de `jugadores` con sus reglas explicadas, las tres preguntas respondidas paso a paso, la explicación del `equipo_id` y el documento JSON.

**Entrega:** `practicas/ej01-explorar-liga.md`

---

## Ejercicio 2 — La radio del recreo {#ejercicio-2}

**Objetivo:** diseñar una tabla eligiendo sus campos, sus tipos de datos, su clave primaria y qué campos son obligatorios, y crearla en SQLite.

La radio del instituto pone música en el recreo y quiere guardar sus canciones en una base de datos. Ahora las apuntan en esta hoja de cálculo (las canciones y los grupos son inventados):

| Canción | Artista y año | Duración | ¿Explícita? | Géneros |
|---|---|---|---|---|
| Patio de luces | Los Recreos, 2023 | 3:45 | no | pop, rock |
| Timbre final | La Tercera Planta (2021) | 4 min | NO | rock |
| Lunes otra vez | Los Recreos 2024 | 2:58 | sí | pop |
| Patio de luces | Los Recreos, 2023 | 3:45 | no | pop, rock |

**Enunciado**

1. Crea el archivo `ej02-canciones.md` en `practicas/`.
2. Encuentra **al menos cuatro problemas** de la hoja y explica cada uno. Fíjate en cómo se escriben los datos, en qué hay dentro de cada celda y en si se puede distinguir una canción de otra.
3. Diseña la tabla `canciones`. Copia esta tabla y complétala con todos los campos que necesitas:

   ```markdown
   | Campo | Tipo | ¿Obligatorio? | Notas |
   |---|---|---|---|
   | id | INTEGER | Sí | Clave primaria |
   | | | | |
   ```

   Tu diseño debe cumplir estas condiciones:
   - Los nombres de los campos van en minúsculas, sin tildes ni espacios (`anio`, `duracion_segundos`).
   - Cada campo guarda **un solo dato**: el artista y el año van separados, y guarda solo el género principal.
   - La duración permite sumar y ordenar canciones.
   - Hay al menos un campo **opcional**.
4. Justifica en dos o tres líneas cómo guardas la **duración** y si la canción es **explícita**.
5. Crea el archivo `ej02-canciones.sql` en `practicas/` con este código. Sustituye cada `______` por el tipo del campo y añade `NOT NULL` a los campos que hayas decidido que son obligatorios. Si en tu diseño has puesto otros campos, cámbialos.

   ```sql
   CREATE TABLE canciones (
     id                 ______ PRIMARY KEY,
     titulo             ______ NOT NULL,
     artista            ______,
     anio               ______,
     duracion_segundos  ______,
     explicita          ______,
     genero             ______
   );
   ```

6. Debajo, añade **tres canciones** de la hoja, sin repetir ninguna, siguiendo este modelo. No hace falta escribir el `id`: SQLite lo pone solo.

   ```sql
   INSERT INTO canciones (titulo, artista, anio, duracion_segundos, explicita, genero)
   VALUES ('Patio de luces', 'Los Recreos', 2023, 225, 0, 'pop');
   ```

7. Crea una base de datos vacía llamada `ej02-canciones.db` ([cómo se hace](instalacion-sqlite.md#crear-una-base-de-datos-vacia)) y ábrela. En el editor de consultas, ejecuta **de una en una** las instrucciones de tu `.sql` con `Mayús + Intro`: primero el `CREATE TABLE` y después cada `INSERT`. Si SQLite da un error, corrige el `.sql` y vuelve a ejecutarlo.

**Resultado esperado:** al abrir `ej02-canciones.db` aparece la tabla `canciones` con tres registros, numerados 1, 2 y 3, y con la duración en segundos. En el archivo `.md` están los problemas de la hoja, el diseño de la tabla y la justificación.

**Entrega:** `practicas/ej02-canciones.md` y `practicas/ej02-canciones.sql`. El archivo `.db` no hace falta entregarlo: se puede volver a crear en cualquier momento con el `.sql`.

---

## Ejercicio 3 — Concurso de bandas {#ejercicio-3}

**Objetivo:** diseñar una base de datos con varias entidades relacionadas: dibujar su diagrama entidad-relación con Mermaid y pasarlo a tablas con sus claves primarias y ajenas.

**Enunciado del problema.** El instituto organiza un concurso de bandas. De cada **banda** se guarda su nombre, que no se puede repetir, su estilo y el curso del que es. Cada banda está formada por varios **músicos**; de cada músico se guarda su alias artístico y el instrumento que toca. Un músico solo puede estar en una banda. Cada banda presenta una o varias **canciones** propias, de las que se guarda el título y la duración en segundos.

**Enunciado**

1. Crea el archivo `ej03-concurso-bandas.md` en `practicas/`.
2. **Entidades y atributos.** Haz una lista con las entidades del problema y, para cada una, sus atributos y su identificador.
3. **Relaciones.** Para cada relación, escribe las dos preguntas que te dan su cardinalidad y su respuesta, como en los apuntes:
   > ¿Una banda cuántos músicos tiene? … ¿Un músico en cuántas bandas está? … Entonces es …
4. **Diagrama.** Dibuja el diagrama entidad-relación con Mermaid, con todos los atributos y con `PK` y `FK` donde corresponda. Pruébalo en [mermaid.live](https://mermaid.live) y, cuando se dibuje bien, cópialo en tu archivo dentro de un bloque así:

   ````markdown
   ```mermaid
   erDiagram
     BANDA ||--o{ MUSICO : "tiene"
   ```
   ````

5. **Tablas.** Pasa el diagrama a tablas. Copia esta tabla y complétala:

   ```markdown
   | Tabla | Clave primaria | Claves ajenas | Otros campos |
   |---|---|---|---|
   | | | | |
   ```

6. **Piensa.** Si las normas cambiaran y un músico pudiera tocar en **varias** bandas, ¿qué cardinalidad tendría la relación? ¿Qué tablas tendrías que cambiar o crear? Explícalo en tres o cuatro líneas.

**Resultado esperado:** un diagrama con tres entidades y dos relaciones 1:N que se dibuja sin errores en mermaid.live (y en GitHub, cuando lo subas); una tabla con `bandas`, `musicos` y `canciones`, con la clave ajena en el lado correcto de cada relación; y la respuesta razonada del paso 6.

**Entrega:** `practicas/ej03-concurso-bandas.md`

---

## Ampliación — El jurado (opcional) {#ampliacion}

**Objetivo:** resolver una relación N:M con atributos propios.

**Enunciado del problema.** El concurso tiene un **jurado** formado por varios profesores y profesoras. De cada miembro del jurado se guarda su nombre y su departamento. Cada miembro del jurado **puntúa** todas las canciones del concurso con una nota del 1 al 10.

**Enunciado**

1. Añade al final de `ej03-concurso-bandas.md` un apartado `## Ampliación`.
2. Escribe la cardinalidad de la relación entre el jurado y las canciones, con sus dos preguntas.
3. Amplía tu diagrama Mermaid con la nueva entidad y la nueva relación, ya convertida en tablas: ¿qué tabla nueva necesitas y qué campos tiene?
4. ¿Dónde se guarda la nota del 1 al 10? ¿Qué regla pondrías para que no se pueda guardar un 15?
5. Un miembro del jurado no debería puntuar dos veces la misma canción. ¿Cómo lo impedirías?

**Resultado esperado:** el diagrama ampliado, con una tabla intermedia entre el jurado y las canciones que guarda la nota, y las respuestas de los pasos 4 y 5.

**Entrega:** en el mismo archivo, `practicas/ej03-concurso-bandas.md`

---

[⬅ Volver a UT4](index.md) · [Qué es una base de datos](bases-datos.md) · [SQLite en Visual Studio Code](instalacion-sqlite.md) · [Diseño de bases de datos](diseno-bd.md) · [Prácticas de bases de datos](practicas-bd.md)