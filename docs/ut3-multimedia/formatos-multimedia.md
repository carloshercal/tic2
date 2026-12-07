---
title: UT3 — Formatos multimedia
---

# Formatos de imagen, audio y vídeo

Una pieza multimedia mezcla archivos de muchos tipos. Elegir bien el **formato** hace que se vea nítida, que suene bien, que no pese demasiado y que funcione al abrirla en otro ordenador. En esta página vas a ver qué formato usar en cada caso, cómo influyen la resolución y el peso, y cómo citar el material ajeno.

> **Para la pieza de la UT3:** fotos en **JPG**, logotipos o capturas con texto en **PNG**, audio en **MP3** y vídeo en **MP4**. Si usas solo estos cuatro, no tendrás problemas en PowerPoint ni en Clipchamp.

## 1. Conceptos básicos

| Concepto | Qué es | Ejemplo |
|---|---|---|
| **Formato** | La forma en que se guardan los datos del archivo. Se reconoce por la **extensión** | `foto.jpg`, `cancion.mp3` |
| **Compresión** | Reducir el tamaño del archivo | Una foto de 6 MB que queda en 1 MB |
| **Con pérdida** | Para pesar menos, se descarta información que apenas se nota. Si se abusa, se ve o se oye peor | JPG, MP3, MP4 |
| **Sin pérdida** | Pesa menos, pero se conserva toda la información | PNG, ZIP |
| **Peso** | Lo que ocupa el archivo: KB, MB, GB (1 MB = 1024 KB) | Una canción en MP3: unos 4 MB |

> Cambiar la extensión de un archivo a mano (renombrar `foto.png` como `foto.jpg`) **no** lo convierte a otro formato: solo lo estropea. Para convertir hay que usar un programa.

## 2. Imágenes

### Mapa de bits y vectoriales

- **Mapa de bits** (*bitmap*): la imagen está formada por una cuadrícula de **píxeles**, cada uno de un color. Es lo que hace una cámara o el móvil. Si la amplías mucho, se ven los cuadraditos (se *pixela*).
- **Vectorial**: la imagen se guarda como formas geométricas (líneas, curvas, rellenos). Se puede ampliar todo lo que quieras sin perder calidad. Se usa para logotipos, iconos y dibujos sencillos, no para fotos.

### Formatos de imagen

| Formato | Tipo | Compresión | Transparencia | Úsalo para |
|---|---|---|---|---|
| **JPG** (JPEG) | Mapa de bits | Con pérdida | No | **Fotos** |
| **PNG** | Mapa de bits | Sin pérdida | Sí | Capturas de pantalla, imágenes con texto, logotipos con fondo transparente |
| **GIF** | Mapa de bits | Sin pérdida, pero solo 256 colores | Sí (simple) | Animaciones cortas y sencillas |
| **WebP** | Mapa de bits | Con o sin pérdida | Sí | Imágenes en páginas web: pesa menos que JPG y PNG |
| **SVG** | Vectorial | — | Sí | Logotipos e iconos que tienen que verse bien a cualquier tamaño |

**Ejemplo.** La foto de la biblioteca hecha con el móvil va en JPG. El escudo del instituto, si lo tenéis en SVG o en PNG con fondo transparente, se verá limpio sobre cualquier color de diapositiva.

> **Fotos del móvil en HEIC.** Los iPhone guardan las fotos en **HEIC**, que algunos programas no abren. En **Ajustes → Cámara → Formatos**, elige **Más compatible** para que las haga en JPG, o conviértelas antes de subirlas.

### Resolución y peso de una imagen

La **resolución** es el número de píxeles: ancho × alto. Cuantos más píxeles, más detalle… y más peso.

| Resolución | Píxeles | Uso |
|---|---|---|
| 1280 × 720 (HD) | 0,9 millones | Imagen de media diapositiva |
| 1920 × 1080 (Full HD) | 2 millones | Imagen a **pantalla completa** en una presentación o un vídeo |
| 4000 × 3000 | 12 millones (12 megapíxeles) | Foto típica de un móvil |

Sin comprimir, cada píxel ocupa 3 bytes (rojo, verde y azul). Una imagen de 1920 × 1080 ocuparía:

```text
1920 × 1080 × 3 bytes = 6 220 800 bytes ≈ 6 MB
```

En JPG la misma imagen pesa unos 300-800 KB: la compresión la reduce más de diez veces.

**Para la pieza:** una foto no necesita más de **1920 píxeles de ancho**. Si pones diez fotos de 12 megapíxeles, la presentación pesará mucho y tardará en abrirse.

## 3. Audio

### Formatos de audio

| Formato | Compresión | Peso aproximado (1 minuto) | Úsalo para |
|---|---|---|---|
| **MP3** | Con pérdida | 1 MB a 128 kbps · 2,4 MB a 320 kbps | **Música y narración**: funciona en todas partes |
| **M4A** (AAC) | Con pérdida | Algo menos que un MP3 de la misma calidad | Grabaciones del móvil (la grabadora del iPhone usa M4A) |
| **WAV** | Sin compresión | Unos 10 MB | Grabar y editar con la máxima calidad; no para la versión final |
| **OGG** | Con pérdida | Parecido a MP3 | Juegos y páginas web |

La **tasa de bits** (*bitrate*), en **kbps** (kilobits por segundo), indica cuánta información se guarda por segundo. A más kbps, mejor sonido y más peso. Para una narración basta con **128 kbps**; para música, entre 192 y 320 kbps.

**Ejemplo.** Una narración de 90 segundos grabada en WAV pesa unos 15 MB; en MP3 a 128 kbps, unos 1,5 MB, y suena igual de bien en el aula.

**Grabar la narración:**

- Busca un sitio sin ruido de fondo (no el pasillo en el recreo).
- Habla a un palmo del micrófono del móvil o del portátil, despacio y vocalizando.
- Graba cada escena por separado: si te equivocas, solo repites un trozo.

## 4. Vídeo

### Contenedor y códec

Un archivo de vídeo tiene dos partes:

- El **contenedor** es el «paquete» que junta la imagen, el sonido y, a veces, los subtítulos. Es lo que indica la extensión: `.mp4`, `.mov`, `.webm`.
- El **códec** es el sistema que comprime la imagen y el sonido dentro del paquete. El más habitual es **H.264** para la imagen y **AAC** para el sonido.

Por eso dos archivos `.mp4` pueden comportarse distinto: si uno usa un códec poco común, puede que no se reproduzca.

### Formatos de vídeo

| Formato | Úsalo para |
|---|---|
| **MP4** (H.264 + AAC) | **El formato universal.** Funciona en PowerPoint, Clipchamp, el navegador y el móvil |
| **MOV** | Vídeos de iPhone y Mac. Si da problemas, conviértelo a MP4 |
| **WebM** | Vídeo en páginas web |
| **AVI**, **WMV** | Formatos antiguos. Mejor evitarlos |

### Resolución, fotogramas y peso

- **Resolución:** 1280 × 720 (**720p**) o 1920 × 1080 (**1080p**). Para la pieza, 720p o 1080p es suficiente; no grabes en 4K.
- **Fotogramas por segundo** (**fps**): cuántas imágenes se muestran cada segundo. Lo normal es **30 fps**.
- **Peso aproximado** de 1 minuto: unos 40 MB en 720p y unos 60-130 MB en 1080p, según el móvil.

**Ejemplo.** Un vídeo de 10 segundos del patio grabado en 1080p pesa unos 15-20 MB. Diez segundos bastan para la pieza: recorta lo que sobre antes de insertarlo.

## 5. Qué formato elijo para la pieza

| Quiero… | Formato | Cuidado con |
|---|---|---|
| Insertar una foto | JPG, como máximo 1920 px de ancho | Personas reconocibles y fondos con datos |
| Insertar un logotipo o una captura | PNG (o SVG) | Que se lea el texto |
| Poner música o narración | MP3 | Que la música tenga licencia |
| Insertar un vídeo corto | MP4, 720p o 1080p, de 5 a 15 segundos | El peso: recórtalo antes |
| Entregar el vídeo de Clipchamp | MP4 exportado en 720p o 1080p | Guardarlo en el canal del grupo |

En PowerPoint en la web: **Insertar → Imágenes**, **Insertar → Vídeo** o **Insertar → Audio**, y elige el archivo de tu equipo o de OneDrive. Si un archivo da error al insertarlo, conviértelo a JPG, MP3 o MP4.

## 6. Repaso de licencias

Que una imagen, una canción o un vídeo esté en internet **no** significa que se pueda usar. Puedes usarlo si es **tuyo**, si tiene una **licencia** que lo permite o si es de **dominio público**.

### Licencias Creative Commons

Las licencias **Creative Commons** (CC) combinan cuatro condiciones:

| Símbolo | Significa | Qué tienes que hacer |
|---|---|---|
| **BY** | Reconocimiento | Citar al autor (en todas las licencias CC) |
| **SA** | Compartir igual | Si lo modificas, compartirlo con la misma licencia |
| **NC** | No comercial | No usarlo para ganar dinero |
| **ND** | Sin obras derivadas | No modificarlo (ni recortarlo ni añadirle texto encima) |

Además, **CC0** significa que el autor renuncia a sus derechos: se puede usar sin citar, aunque citar sigue siendo buena práctica.

> Para la pieza valen todas las licencias CC, porque no es un uso comercial. Pero si una imagen es **ND**, no la recortes ni le pongas texto encima.

### Dónde buscar

| Sitio | Qué tiene | Licencia |
|---|---|---|
| [Openverse](https://openverse.org) | Buscador de imágenes y audio | CC y dominio público (indica cuál en cada archivo) |
| [Wikimedia Commons](https://commons.wikimedia.org) | Imágenes, audio y vídeo | CC y dominio público |
| [Pexels](https://www.pexels.com) y [Pixabay](https://pixabay.com) | Fotos y vídeos | Licencia propia del sitio: permite usarlos gratis sin citar, pero **no es CC**. Cítalos igualmente |
| Biblioteca de audio de YouTube | Música y efectos | Indica en cada pista si hay que citar al autor |

### Cómo citar: autor, título, fuente y licencia

En la diapositiva de créditos y en la columna **Fuente y licencia** del guion, cada material ajeno lleva:

```text
«Biblioteca de noche», de Ana Pérez (Wikimedia Commons), CC BY-SA 4.0
https://commons.wikimedia.org/wiki/File:...
```

Una forma fácil de recordarlo: **¿quién** lo hizo, **qué** es, **dónde** está y **con qué** licencia?

## Errores frecuentes

- **Insertar fotos del móvil sin reducirlas.** La presentación pesa cientos de MB y tarda en abrirse o no deja insertar más archivos.
- **Usar PNG para fotos.** Pesa varias veces más que el mismo JPG sin verse mejor.
- **Ampliar una imagen pequeña** para que ocupe toda la diapositiva. Se pixela. Busca otra con más resolución.
- **Cambiar la extensión a mano** para «convertir» un archivo. Se queda estropeado.
- **Grabar la narración con ruido de fondo** o muy lejos del micrófono. Repite la grabación en un sitio tranquilo.
- **Vídeos largos sin recortar.** Diez segundos bien elegidos valen más que un minuto.
- **Creer que lo que está en Google se puede usar.** Busca en Openverse o en Wikimedia Commons y comprueba la licencia de cada archivo.
- **Citar solo «Google» o «Internet»** como fuente. Hay que poner el autor, el sitio, la licencia y el enlace.
- **Recortar o retocar una imagen ND.** Esa licencia no permite modificarla.

---

[⬅ Volver a UT3](index.md) · [Trabajo colaborativo en la nube](trabajo-colaborativo.md) · [Formatos multimedia](formatos-multimedia.md) · [El reto](reto.md) · [Entrega y evaluación](evaluacion.md)
