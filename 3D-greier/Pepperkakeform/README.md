# Pepperkakeform

`pepperkakeform.scad` lager ei pepperkakeform fra omrisset i ei SVG-fil
(standard: `jallapepperkake.svg`).

- Skjærekant som smalner av mot tuppen (`edge_wall`, `edge_height`)
- Flat trykkflate på toppen (`flange_width`, standard 5 mm, `flange_thickness`)
- Fase mellom trykkflate og vegg for styrke (`chamfer`)
- Total høyde `height` (standard 15 mm), veggtykkelse `wall`
- `svg_scale` for å skalere SVG-en

Modellen er orientert for utskrift med trykkflaten ned mot printbedet.
Alle parametre kan justeres i Customizer i OpenSCAD.

Render raskt med: `openscad --backend=manifold -o pepperkakeform.stl pepperkakeform.scad`

Etter hver endring i `pepperkakeform.scad`: lag ny `pepperkakeform.stl` med kommandoen over.

## Fra bilde (PNG, JPEG, GIF, ...)

`bilde2svg.sh` gjør om et bilde til SVG-omriss med ImageMagick og potrace
(`brew install imagemagick potrace`):

    ./bilde2svg.sh figur.png figur.svg 80     # 80 mm bred
    openscad --backend=manifold -D 'svg_file="figur.svg"' -o figur.stl pepperkakeform.scad

Mørke områder blir forma, og hull inni figuren fylles slik at bare
ytterkanten brukes. Bildet bør ha én mørk figur på lys eller gjennomsiktig
bakgrunn. Juster terskelen med et fjerde argument (prosent, standard 50).

## Kodestil

- Bruk *alltid* `{}` rundt blokker – `if`/`else`, `for`, moduler og
  transformasjoner (`translate`, `mirror`, `linear_extrude` osv.), også når
  blokka bare har ett barn.

## Lisens

GNU Affero General Public License v3.0 eller senere (AGPL-3.0-or-later).
Se <https://www.gnu.org/licenses/agpl-3.0.html>.
