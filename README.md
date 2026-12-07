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

**Ya está conectado** al proyecto `navidad-neiva` (ref `djzowhplieqrqrpqookd`, región São Paulo): el SQL de `supabase.sql` está ejecutado y la `anon key` va en `index.html`. Cada confirmación guarda una fila por envío (titular + invitados), actualiza si repites el nombre y devuelve el total.

Si necesitas recrearlo desde cero:

1. Crea un proyecto en [supabase.com](https://supabase.com) (plan gratis, región São Paulo).
2. Abre **SQL Editor**, pega todo `supabase.sql` y ejecútalo.
3. En **Project Settings → API** copia el **Project URL** y la **anon public key**.
4. Pégalos en `index.html`:

   ```js
   const SUPABASE_URL = "https://TU-PROYECTO.supabase.co";
   const SUPABASE_ANON_KEY = "TU-ANON-KEY";
   ```

Con las claves vacías la página no guarda: solo abre WhatsApp.

**Para revisar:** entra al [panel privado](https://dylanolaya.github.io/navidad-neiva/panel.html) con la clave de abajo. También puedes ver **Table Editor → rsvps**: una fila por confirmación con `name`, `guests`, `party_size` y fechas. La vista `resumen_asistencia` da confirmaciones y asistentes; el panel exporta a CSV.

### Panel privado

- URL: `https://dylanolaya.github.io/navidad-neiva/panel.html`
- Clave: `navidad-tzpb-5t7k-zbdw` (cópiala en `panel-clave.txt`; no está en el repo)
- Muestra totales, la lista con invitados y un botón **CSV**. La clave se guarda como hash SHA-256 en la tabla `app_secrets`, no en el HTML.
- Para cambiar la clave: en **SQL Editor** ejecuta
  `update public.app_secrets set value = encode(digest('NUEVA-CLAVE', 'sha256'), 'hex') where name = 'admin_key';`
- El panel no está enlazado desde la invitación y `robots.txt` lo excluye, pero **la protección real es la clave**: quien tenga la URL sin clave solo ve el formulario de acceso.

Seguridad: la tabla tiene RLS y no acepta lectura directa (responde 401). La página solo ejecuta `confirm_rsvp` y `get_totals`. Nunca uses la `service_role` en el navegador.

## Editar

- **Textos, fecha y lugar:** en `index.html`. Busca "12 de diciembre" y "Altos de la Colina".
- **Cuenta regresiva:** `new Date("2026-12-12T09:00:00-05:00")`.
- **WhatsApp:** busca `573219615989`.
- **Música:** `assets/audio/jingle.mp3`, en bucle; se activa con el botón circular flotante.
- **Vista previa:** si cambias el diseño, regenera `og-image.png` a 1200×630.

## Publicar en GitHub Pages

Ya publicado desde `main` (raíz) en **https://dylanolaya.github.io/navidad-neiva/**.

1. Para actualizar: `git push` a `main`; Pages reconstruye solo (1–3 min).
2. Si cambias el diseño, regenera `og-image.png` a 1200×630 y mantén `og:image` con la URL absoluta.
3. Revisa el estado del despliegue con `gh api repos/dylanolaya/navidad-neiva/pages/builds/latest`.

## Notas

- Los navegadores móviles bloquean el autoplay: la música empieza al tocar el regalo.
- El mapa usa el embed público de Google Maps, sin API key.
- Respeta `prefers-reduced-motion`: sin animaciones, la invitación se muestra de inmediato.
