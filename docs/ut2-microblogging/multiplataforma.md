---
title: UT2 — Interacción multiplataforma
---

# Interacción multiplataforma

Tu bitácora no vive aislada: alguien la comparte en un chat, un compañero la enlaza desde su red social o tú quieres comentar un post que has visto en Bluesky. En esta página vas a conectar tu bitácora con otras plataformas de tres formas:

| Qué | Dirección | Para qué sirve |
|---|---|---|
| **Enlaces para compartir** | De tu bitácora → a otras plataformas | Que quien te lee publique tu bitácora en su red con un clic |
| **Vista previa con Open Graph** | Cuando alguien pega tu enlace en otra plataforma | Que aparezca una tarjeta con título, descripción e imagen, y no solo una URL |
| **Contenido insertado** | De otras plataformas → a tu bitácora | Mostrar un post de otra red dentro de tu página |

Todo se hace con HTML que ya conoces: enlaces `<a>`, etiquetas `<meta>` en el `<head>` y código de insertar, como el del vídeo de YouTube.

## 1. Enlaces para compartir

Un botón de «Compartir en…» es, en realidad, un **enlace normal** a una dirección especial de cada plataforma. Esa dirección abre el editor de la plataforma con el texto ya escrito. La persona solo tiene que revisarlo y pulsar «Publicar».

### Cómo es una URL para compartir

```text
https://bsky.app/intent/compose?text=Diario%20de%20una%20corredora
└──────── dirección de la plataforma ───────┘ └┬─┘└──────┬───────┘
                                               │        valor (codificado)
                              parámetro: después de ?
```

- Detrás del `?` van los **parámetros**: `nombre=valor`.
- Si hay varios, se separan con `&`: `?text=…&url=…`.
- El valor va **codificado**: los espacios y los símbolos especiales se sustituyen por códigos que empiezan por `%`.

### Codificar el texto

Una URL no puede llevar espacios ni algunos símbolos, porque tienen un significado especial. Estos son los que más vas a usar:

| Carácter | Código | Por qué hay que codificarlo |
|---|---|---|
| espacio | `%20` | Una URL no admite espacios |
| `#` | `%23` | Sin codificar, todo lo que va detrás se pierde: el navegador lo toma como un ancla |
| `&` | `%26` | Sin codificar, corta el parámetro |
| `:` | `%3A` | Forma parte de `https://` |
| `/` | `%2F` | Forma parte de la URL que compartes |
| `?` | `%3F` | Marca el inicio de los parámetros |

Las tildes, la ñ y los emojis también se codifican (`é` → `%C3%A9`). No hace falta que lo hagas a mano. Abre la consola del navegador (**F12 → Consola**) y escribe:

```js
encodeURIComponent("Diario de una corredora: mi bitácora de running #Running")
```

La consola te devuelve el texto codificado, listo para pegarlo detrás de `text=`.

### Direcciones de cada plataforma

Comprobadas en noviembre de 2026. Sustituye `TEXTO` y `URL` por tus valores **codificados**.

| Plataforma | Dirección para compartir |
|---|---|
| **Bluesky** | `https://bsky.app/intent/compose?text=TEXTO` (la URL va dentro del texto) |
| **Mastodon** | `https://share.joinmastodon.org/#text=TEXTO` (la URL va dentro del texto) |
| **X** | `https://x.com/intent/tweet?text=TEXTO&url=URL` |
| **Threads** | `https://www.threads.com/intent/post?text=TEXTO&url=URL` |
| **WhatsApp** | `https://wa.me/?text=TEXTO` (la URL va dentro del texto) |
| **Telegram** | `https://t.me/share/url?url=URL&text=TEXTO` |
| **Correo** | `mailto:?subject=ASUNTO&body=TEXTO` |

Mastodon no tiene una dirección única, porque hay miles de servidores. `share.joinmastodon.org` es la página oficial que pregunta a cada persona en qué servidor tiene su cuenta y la lleva allí.

### La barra de compartir de tu bitácora

Ponla en un `<aside>` (contenido complementario) entre la cabecera y el timeline. Cada enlace se abre en una pestaña nueva con `target="_blank"` para que no se pierda tu bitácora.

```html
<aside class="compartir">
  <p>
    Comparte esta bitácora:
    <a href="https://bsky.app/intent/compose?text=Diario%20de%20una%20corredora%20https%3A%2F%2Fiesviadelaplata-tic2-2026.github.io%2Fut2-microblogging-tuusuario%2F" target="_blank">Bluesky</a> ·
    <a href="https://share.joinmastodon.org/#text=Diario%20de%20una%20corredora%20https%3A%2F%2Fiesviadelaplata-tic2-2026.github.io%2Fut2-microblogging-tuusuario%2F" target="_blank">Mastodon</a> ·
    <a href="https://wa.me/?text=Diario%20de%20una%20corredora%20https%3A%2F%2Fiesviadelaplata-tic2-2026.github.io%2Fut2-microblogging-tuusuario%2F" target="_blank">WhatsApp</a>
  </p>
</aside>
```

Y unos estilos con lo que ya has visto en CSS, en `css/estilos.css`:

```css
/* Barra de compartir */
.compartir {
  background-color: #ffffff;
  border-bottom: 1px solid #e5e7eb;
  color: #6b7280;
  text-align: center;
  font-size: 0.9rem;
  padding: 16px 20px;
}

.compartir a {
  font-weight: bold;
  border: 1px solid #478ac9;
  padding: 4px 10px;
}
```

Pruébalo: pulsa cada enlace con Live Server y comprueba que se abre el editor de la plataforma con tu texto. **No hace falta que publiques nada**: si no tienes cuenta, la plataforma te pedirá iniciar sesión, y con eso ya sabes que el enlace funciona.

## 2. Vista previa con Open Graph

Cuando pegas un enlace en WhatsApp, Teams o Bluesky, aparece una **tarjeta** con un título, una descripción y una imagen. Para construirla, un programa de la plataforma (un *robot*) visita tu página y lee unas etiquetas `<meta>` del `<head>`. Esas etiquetas siguen el protocolo **Open Graph**, creado por Facebook y que hoy usan casi todas las redes y aplicaciones de mensajería.

Sin Open Graph, la plataforma se inventa la tarjeta con lo que encuentra, o solo muestra la URL.

### Las etiquetas

Ya conoces `<title>` y `<meta name="description">` de la UT1. Open Graph añade estas:

| Etiqueta | Qué indica |
|---|---|
| `og:title` | Título de la tarjeta: el nombre de tu bitácora |
| `og:description` | Una frase que explique de qué va |
| `og:image` | Imagen de la tarjeta. **URL completa**, con `https://` |
| `og:image:alt` | Texto alternativo de esa imagen |
| `og:url` | Dirección de tu bitácora publicada |
| `og:type` | Tipo de contenido. Para una web, `website` |
| `og:locale` | Idioma: `es_ES` |
| `twitter:card` | En X, `summary_large_image` hace que la imagen salga grande |

Así queda el `<head>` de la bitácora de ejemplo:

```html
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Diario de una corredora</title>
  <meta name="description" content="Entrenamientos, carreras y todo lo que aprendo corriendo.">

  <!-- Vista previa al compartir (Open Graph) -->
  <meta property="og:type" content="website">
  <meta property="og:locale" content="es_ES">
  <meta property="og:url" content="https://iesviadelaplata-tic2-2026.github.io/ut2-microblogging-tuusuario/">
  <meta property="og:title" content="Diario de una corredora">
  <meta property="og:description" content="Entrenamientos, carreras y todo lo que aprendo corriendo.">
  <meta property="og:image" content="https://iesviadelaplata-tic2-2026.github.io/ut2-microblogging-tuusuario/img/portada.jpg">
  <meta property="og:image:alt" content="Pista de atletismo vacía al amanecer, con niebla">
  <meta name="twitter:card" content="summary_large_image">

  <link rel="stylesheet" href="css/estilos.css">
</head>
```

Fíjate en dos detalles:

- Las de Open Graph usan **`property`**; la de X y la descripción usan **`name`**.
- En `og:image` la ruta es **completa**. El robot de la plataforma no está «dentro» de tu carpeta, así que `img/portada.jpg` no le sirve.

### La imagen de la tarjeta

- Formato **JPG o PNG**. SVG no funciona en casi ninguna plataforma (por eso no vale `ejemplo.svg` de la plantilla).
- **Apaisada**, casi el doble de ancha que de alta. La medida más usada es **1200 × 630 píxeles**.
- Que represente tu bitácora y que sea tuya o tenga licencia, como cualquier otra imagen.
- **Sin personas reconocibles**: la imagen viaja con cada enlace que se comparta.

Puedes recortar una foto tuya con Paint o con el editor de fotos del ordenador y guardarla como `img/portada.jpg`.

### Comprobar la vista previa

La vista previa solo funciona con la bitácora **publicada**: el robot no puede entrar en tu Live Server.

1. Haz `commit` y `push`, y espera uno o dos minutos.
2. Pega la URL de tu bitácora en un chat de Teams contigo mismo, sin enviarlo: debajo aparece la tarjeta.
3. También puedes pegarla en [opengraph.xyz](https://www.opengraph.xyz), que muestra cómo se verá en varias redes.

Las plataformas **guardan en caché** la tarjeta durante un tiempo. Si has corregido algo y sigue saliendo la versión vieja, añade `?v=2` al final de la URL al probar: para la plataforma es una dirección nueva.

## 3. Insertar posts de otras plataformas

Ya has insertado un vídeo de YouTube con un `<iframe>`. Con un post de una red de microblogging se hace igual: la plataforma te da un **código de insertar** y tú lo pegas en tu HTML. El post se ve con su autor, su fecha y su enlace al original.

Es lo que en una red social sería un **repost con comentario**: tú escribes por qué lo compartes y debajo aparece el post original.

### Bluesky

No necesitas cuenta: los posts públicos de Bluesky se pueden ver en `bsky.app` sin iniciar sesión.

1. Abre el post en `bsky.app` y copia su dirección de la barra del navegador (tiene la forma `https://bsky.app/profile/…/post/…`).
2. Entra en [embed.bsky.app](https://embed.bsky.app), pega la dirección y copia el código que aparece.
3. Pégalo en tu post, sin cambiarlo.

El código es parecido a este (no lo escribas a mano; cópialo siempre de la plataforma):

```html
<blockquote class="bluesky-embed" data-bluesky-uri="at://…" data-bluesky-cid="…">
  <p lang="es">Texto del post original…</p>
  &mdash; Nombre de la cuenta (<a href="https://bsky.app/profile/…">@cuenta.bsky.social</a>)
  <a href="https://bsky.app/profile/…/post/…">30 de noviembre de 2026</a>
</blockquote>
<script async src="https://embed.bsky.app/static/embed.js" charset="utf-8"></script>
```

El `<blockquote>` ya trae el texto del post. El `<script>` lo sustituye por una versión completa, con imágenes y botones. Si el script no carga, al menos se ve la cita.

### Mastodon

En el post, pulsa **⋯** y busca la opción **Insertar** (en algunos servidores, «Obtener código de inserción»). Copia el código y pégalo igual que el de Bluesky. Algunos servidores solo muestran esa opción si has iniciado sesión; si no la ves, usa un post de Bluesky.

### Integrarlo en tu bitácora

El post insertado va dentro de un `<article class="post">` como los demás, con el tipo **Repost**, tu comentario y el código dentro de un `<div class="insertado">`:

```html
<article class="post">
  <header class="post-cabecera">
    <h2>Diario de una corredora</h2>
    <p class="meta">
      @corre_lola · <time datetime="2026-12-01">1 dic.</time>
      <span class="tipo">Repost</span>
    </p>
  </header>
  <p>La federación publica el calendario de carreras de 2027. ¡Ya tengo la primera marcada! 🗓️ <a class="etiqueta" href="#">#Running</a></p>
  <div class="insertado">
    <!-- Aquí va el código copiado de embed.bsky.app -->
  </div>
  <footer class="post-pie">
    <p>💬 0 · 🔁 0 · ❤️ 0</p>
  </footer>
</article>
```

```css
/* Post de otra plataforma insertado */
.insertado {
  margin-bottom: 12px;
}
```

Antes de insertar un post, piensa:

- **Solo posts públicos** de cuentas de instituciones, clubes, medios o artistas. No insertes posts de particulares ni de compañeros.
- **El post sigue siendo de su autor.** El código de insertar ya muestra quién es y enlaza al original: no lo borres.
- **Tu comentario también cuenta:** 280 caracteres como máximo y de 1 a 3 etiquetas.
- **Lo insertado carga contenido de otro servidor**, que puede guardar datos de quien visita tu página. Inserta solo lo que aporte algo a tu bitácora.

## Errores frecuentes

- **No codificar el texto.** Un `#Running` sin codificar corta el texto en el `#`, y un espacio o un `&` sueltos estropean el enlace. Codifícalo con `encodeURIComponent` en la consola.
- **Compartir la URL de Live Server.** `http://127.0.0.1:5500/index.html` solo existe en tu ordenador. En los enlaces y en `og:url` va la dirección de GitHub Pages.
- **Ruta relativa en `og:image`.** `img/portada.jpg` funciona en la página, pero no en la tarjeta: el robot necesita la URL completa con `https://`.
- **Usar una imagen SVG** como `og:image`. Usa JPG o PNG.
- **Escribir `name` en lugar de `property`** en las etiquetas `og:`, o al revés en `twitter:card`.
- **Esperar ver la tarjeta con Live Server.** La vista previa solo funciona con la bitácora publicada.
- **Pensar que no has guardado los cambios** porque la tarjeta no cambia. Es la caché de la plataforma: prueba con `?v=2` al final de la URL.
- **Pegar el enlace al post** (`https://bsky.app/profile/…`) en lugar del código de insertar. Así solo se ve un enlace, no el post.
- **Insertar posts de personas particulares** o que no aportan nada al tema de tu bitácora.

---

[⬅ Volver a UT2](index.md) · [Qué es el microblogging](microblogging.md) · [Escribir para microblogging](escribir-microblogging.md) · [Montar tu bitácora](bitacora.md) · [Interacción multiplataforma](multiplataforma.md) · [Prácticas de microblogging](practicas-microblogging.md) · [Entrega y evaluación](evaluacion.md)
