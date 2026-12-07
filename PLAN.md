# Plan · Compartir Navideño · La Biblia Dice

## Datos

- **Organiza:** La Biblia Dice
- **Evento:** Compartir Navideño
- **Fecha:** sábado 12 de diciembre de 2026
- **Hora:** 9:00 – 10:30 a. m.
- **Lugar:** Conjunto Residencial Altos de la Colina, Neiva
- **Mapa:** https://maps.app.goo.gl/Pie4jhJ9uc52K3Z19 (2.9384872, -75.2425075)
- **Versículo:** Salmos 133:1 · Reina-Valera 1960
- **WhatsApp:** +57 321 961 5989

## Entregables

| Archivo | Estado |
|---|---|
| `index.html` (rediseño navideño, formulario y animaciones) | Hecho |
| `supabase.sql` (tabla, RPC y permisos) | Hecho |
| Confirmaciones en Supabase con deduplicación por nombre | Hecho |
| Mensaje de WhatsApp con nombre e invitados | Hecho |
| Filas dinámicas (Enter, + y ×) y total en vivo | Hecho |
| `og-image.png` 1200×630 | Hecho |
| Fuentes locales y créditos | Hecho |
| `mensaje-whatsapp.txt`, `enlaces.md`, `README.md`, `CREDITOS.md` | Hecho |
| Publicación en GitHub Pages | Pendiente de autenticación |

## Diseño

- Paleta: verde pino `#0E3B2E`, cranberry `#B5122F`, dorado `#D9A441`, crema `#FFF6E5`.
- Tipografías: Mountains of Christmas (título), Great Vibes (acentos), Nunito (texto).
- Estructura corta: héroe → invitación y versículo → lugar → confirmación → pie.
- Cristal líquido en el panel del héroe, las tarjetas y los botones flotantes.
- Botones circulares pequeños de música y compartir, sin texto.
- Intro: regalo SVG/CSS que se abre; sin imágenes externas.
- Animaciones de scroll con `IntersectionObserver`, parallax suave y `prefers-reduced-motion`.

## Confirmaciones

- Una fila por envío (titular + invitados); `party_size = 1 + invitados`. Se llaman "confirmaciones", no "familias": no sabemos si vienen en familia.
- Nombre normalizado (sin tildes, minúsculas) como clave única: reenviar actualiza.
- RPC `confirm_rsvp` inserta/actualiza y devuelve confirmaciones y asistentes.
- RPC `get_totals` muestra el contador sin exponer nombres.
- La tabla no es accesible directamente desde la página; RLS activo y solo `anon`.
- Respaldo: si falla el guardado, el botón de WhatsApp queda disponible.
- `panel.html` lista nombres y totales con clave propia (RPC `admin_rsvp`, hash en `app_secrets`) y exporta CSV.

## Pendiente

1. Probar el panel privado en producción.
2. Opcional: regenerar `og-image.png` si cambia el diseño.
