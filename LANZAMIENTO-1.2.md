# Lanzamiento 1.2 en spnt.money

Rama `release/1.2` (desde `main` 4f0940a). Este archivo y `lanzamiento-1.2.sh` se borran solos en el paso 3:
GitHub Pages publica todo lo que está en `main`.

## Qué ya está en la rama

- Portada ×6: sección «Tu plan» con la tesis («El gasto se explica. El ingreso se decide.»), Presupuesto
  (`img/<idioma>/presupuesto.jpg`) y Metas (`img/<idioma>/metas.jpg`), con la nota de Premium.
- Análisis y Movimientos: ticks de la 1.2 (límites en el gasto por categoría, suscripciones, «Lo de siempre»,
  Deshacer, búsqueda por monto, foto del recibo).
- Precios: «Presupuesto y metas de ahorro» encabeza la lista de Premium. Precios sin cambio ($3.99 / $29.99).
- Pregunta nueva «¿Presupuesto y Metas son gratis?» (p7) en la portada.
- `description`, `og:description`, JSON-LD y el subtítulo del hero mencionan presupuesto y metas.

## El día que la App Store aprueba

1. Las capturas y clips de los 6 idiomas ya están en `finances_app/docs/sitio-1.2/` (receta
   `docs/recetas/clips-sitio.md`). Revisá qué falta sin tocar nada:
   ```
   zsh lanzamiento-1.2.sh --check
   ```
2. Copiá, revisá y commiteá (también pone la fecha de hoy en el sitemap):
   ```
   zsh lanzamiento-1.2.sh
   ```
3. Mirá la rama en local (portada de cada idioma, móvil y escritorio) y hacé merge de `release/1.2` a `main` y push.
   GitHub Pages publica en uno o dos minutos.

## Opcional

- `og/<idioma>.png` (la imagen al compartir) lleva la foto de Inicio de la 1.1. Si la nueva `inicio.jpg` se ve
  distinta, rehacela (1200×630, titular + iPhone con `img/<idioma>/inicio.jpg`).
- Si los widgets quedan en la 1.2, no hay nada que cambiar aquí: el sitio no los menciona.
