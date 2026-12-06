# Compartir Navideño · Neiva

Invitación web para el Compartir Navideño de **Cristian Mora** en Neiva.

- **Fecha:** domingo 20 de diciembre de 2026
- **Hora:** 9:00 – 10:30 a. m.
- **Lugar:** Conjunto Residencial Altos de la Colina, Neiva
- **Contacto:** +57 321 961 5989 · https://wa.me/573219615989

## Archivos

```
index.html            La invitación completa (HTML, CSS y JS en un solo archivo)
og-image.png          Imagen que se ve al compartir el enlace por WhatsApp
assets/fonts/         Playfair Display (licencia OFL incluida)
assets/img/           Imágenes del proyecto
mensaje-whatsapp.txt  Texto listo para enviar por WhatsApp
enlaces.md            Enlaces de RSVP, mapa, calendario y para compartir
```

## Ver en local

Abre `index.html` con doble clic. Funciona sin servidor.

## Editar

- **Textos, fecha, hora y lugar:** todo está en `index.html`. Busca "20 de diciembre" y "Altos de la Colina".
- **Enlaces de WhatsApp:** busca `573219615989` en `index.html`.
- **Cuenta regresiva:** en el `<script>`, la línea `new Date("2026-12-20T09:00:00-05:00")`.
- **Música:** la melodía se genera en el navegador con Web Audio (ambiente tipo caja de música, sin archivo ni derechos). Suena al tocar el botón **Música**. Para usar un MP3 propio, reemplaza la sección "Música" del `<script>` por un `<audio>`; pide ayuda si lo necesitas.
- **Imagen para WhatsApp:** si cambias el diseño, reemplaza `og-image.png` manteniendo 1200×630 px.

## Publicar en GitHub Pages

1. Crea un repositorio público llamado `navidad-neiva` y sube estos archivos.
2. En el repositorio: **Settings → Pages → Source: Deploy from a branch → Branch: main / (root) → Save**.
3. En 1–2 minutos queda en `https://TU-USUARIO.github.io/navidad-neiva/`.
4. Actualiza `og:image` en `index.html` con la URL absoluta:
   `https://TU-USUARIO.github.io/navidad-neiva/og-image.png`
5. Pega el enlace en `mensaje-whatsapp.txt` y en `enlaces.md`.

## Notas

- Los navegadores móviles bloquean el autoplay: la música empieza con un toque, como debe ser.
- La vista previa bonita en WhatsApp necesita que `og:image` sea una URL **absoluta** (paso 4).
- El mapa usa el embed público de Google Maps; no requiere API key.
