#!/bin/zsh
# Deja la rama release/1.2 lista para merge a main el día que la App Store aprueba la 1.2.
#   zsh lanzamiento-1.2.sh            → copia capturas y clips, revisa que no falte nada, actualiza el sitemap y commitea
#   zsh lanzamiento-1.2.sh --check    → solo revisa qué falta (no copia ni commitea)
# Al final se borra a sí mismo y a LANZAMIENTO-1.2.md (el sitio publica todo lo que hay en la rama).
set -euo pipefail
cd "${0:A:h}"
SRC="${SPNT_APP:-$HOME/Documents/Data Projects/finances_app}/docs/sitio-1.2"
LANGS=(es en pt fr de ru)

[[ "$(git branch --show-current)" == release/1.2 ]] || { echo "Corré esto en la rama release/1.2"; exit 1; }

if [[ "${1:-}" != --check ]]; then
  [[ -d "$SRC" ]] || { echo "No existe $SRC"; exit 1; }
  echo "1) Copiando $SRC → sitio"
  rsync -a --exclude raw --exclude .DS_Store "$SRC/" ./
fi

echo "2) Revisando que exista todo lo que las páginas piden"
missing=0
for f in $(git ls-files '*.html'; git ls-files -o --exclude-standard '*.html'); do
  for ref in $(grep -oE '(src|poster|data-loop|data-src)="/[^"]+"' "$f" | sed -E 's/^[a-z-]+="\/(.*)"$/\1/' | sort -u); do
    case "$ref" in
      video/*/pitch) for v in h-light h-dark v-light v-dark; do [[ -f "$ref-$v.mp4" ]] || { echo "   falta $ref-$v.mp4 ($f)"; missing=1; }; done ;;
      video/*/loop-*|video/*/clip-*) [[ "$ref" == *.* ]] || { [[ -f "$ref.mp4" ]] || { echo "   falta $ref.mp4 ($f)"; missing=1; }; } ;;
    esac
    [[ "$ref" != *.* ]] && continue
    [[ -f "$ref" ]] || { echo "   falta $ref ($f)"; missing=1; }
  done
done
for l in $LANGS; do
  for n in presupuesto metas inicio analisis tarjetas; do
    f="img/$l/$n.jpg"
    [[ -f "$f" ]] || continue
    # Lo que no salió de docs/sitio-1.2 es de la 1.1: avisá si la foto es más vieja que la receta.
    [[ -f "$SRC/$f" ]] || echo "   aviso: $f no viene de la receta 1.2 (¿falta correrla en $l?)"
  done
done
(( missing )) && { echo "Faltan archivos: no se commitea."; exit 1; }
echo "   todo está"
[[ "${1:-}" == --check ]] && exit 0

echo "3) Sitemap: lastmod de hoy en las portadas"
today=$(date +%F)
python3 - "$today" <<'EOF'
import re, sys
p = "sitemap.xml"; s = open(p).read(); d = sys.argv[1]
for loc in ["https://spnt.money/"] + [f"https://spnt.money/{l}/" for l in "en pt fr de ru".split()]:
    s = re.sub(rf"(<loc>{re.escape(loc)}</loc>\s*<lastmod>)[^<]*", rf"\g<1>{d}", s)
open(p, "w").write(s)
EOF

echo "4) Commit"
git rm -q --cached lanzamiento-1.2.sh LANZAMIENTO-1.2.md 2>/dev/null || true
git add -A img video sitemap.xml
git commit -q -m "Capturas y clips de la 1.2 (${(j:, :)LANGS})" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
rm -f LANZAMIENTO-1.2.md lanzamiento-1.2.sh
echo "Listo. Revisá en local y después: merge de release/1.2 a main y push (GitHub Pages publica solo)."
