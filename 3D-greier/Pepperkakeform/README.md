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

## Kodestil

- Bruk *alltid* `{}` rundt blokker – `if`/`else`, `for`, moduler og
  transformasjoner (`translate`, `mirror`, `linear_extrude` osv.), også når
  blokka bare har ett barn.

## Lisens

GNU Affero General Public License v3.0 eller senere (AGPL-3.0-or-later).
Se <https://www.gnu.org/licenses/agpl-3.0.html>.
