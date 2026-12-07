# Compartir Navideño · La Biblia Dice

Invitación web para el **Compartir Navideño** de **La Biblia Dice** en Neiva.

- **Fecha:** sábado 12 de diciembre de 2026
- **Hora:** 9:00 – 10:30 a. m.
- **Lugar:** Conjunto Residencial Altos de la Colina, Neiva
- **WhatsApp de confirmaciones:** +57 321 961 5989

## Archivos

```
index.html            Invitación completa (HTML, CSS y JS en un solo archivo)
supabase.sql          Tabla, funciones y permisos para pegar en Supabase
og-image.png          Vista previa al compartir el enlace (1200×630)
assets/fonts/         Mountains of Christmas, Great Vibes y Nunito + licencias
assets/audio/         Música de fondo (ver CREDITOS.md)
mensaje-whatsapp.txt  Texto base para enviar por WhatsApp
enlaces.md            Enlaces de mapa, calendario, compartir y RSVP
```

## Confirmaciones con Supabase

La página guarda una fila por familia y evita duplicados por nombre. Mientras no haya credenciales, el botón abre WhatsApp directamente.

1. Crea un proyecto en [supabase.com](https://supabase.com) (plan gratis, región São Paulo).
2. Abre **SQL Editor**, pega todo `supabase.sql` y ejecútalo.
3. En **Project Settings → API** copia el **Project URL** y la **anon public key**.
4. Pégalos en `index.html`, dentro del `<script>`:

   ```js
   const SUPABASE_URL = "https://TU-PROYECTO.supabase.co";
   const SUPABASE_ANON_KEY = "TU-ANON-KEY";
   ```

5. Listo: cada confirmación actualiza su fila, guarda invitados y devuelve el total.

**Para revisar:** en Supabase, **Table Editor → rsvps** muestra una fila por familia con `name`, `guests`, `party_size` y fechas. La vista `resumen_asistencia` da familias y asistentes; desde el panel puedes exportar a CSV.

Seguridad: la tabla tiene RLS y no acepta acceso directo. La página solo ejecuta `confirm_rsvp` y `get_totals`. Nunca uses la `service_role` en el navegador.

## Editar

- **Textos, fecha y lugar:** en `index.html`. Busca "12 de diciembre" y "Altos de la Colina".
- **Cuenta regresiva:** `new Date("2026-12-12T09:00:00-05:00")`.
- **WhatsApp:** busca `573219615989`.
- **Música:** `assets/audio/jingle.mp3`, en bucle; se activa con el botón circular flotante.
- **Vista previa:** si cambias el diseño, regenera `og-image.png` a 1200×630.

## Publicar en GitHub Pages

1. Sube estos archivos a un repositorio público llamado `navidad-neiva`.
2. **Settings → Pages → Deploy from a branch → main / (root) → Save**.
3. Queda en `https://TU-USUARIO.github.io/navidad-neiva/`.
4. Mantén `og:image` con la URL absoluta de `og-image.png`.

## Notas

- Los navegadores móviles bloquean el autoplay: la música empieza al tocar el regalo.
- El mapa usa el embed público de Google Maps, sin API key.
- Respeta `prefers-reduced-motion`: sin animaciones, la invitación se muestra de inmediato.
