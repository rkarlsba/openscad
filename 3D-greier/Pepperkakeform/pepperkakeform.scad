// Pepperkakeform fra SVG
//
// Leser omrisset fra ei SVG-fil og lager ei pepperkakeform med skjærekant,
// flat trykkflate (flens) på toppen og fase mellom flens og vegg.
// Modellen er orientert for utskrift: flensen ligger på printbedet (z=0)
// og skjærekanten peker opp. Snu den når du bruker den.
//
// SPDX-License-Identifier: AGPL-3.0-or-later
// Lisensiert under GNU Affero General Public License v3.0 eller senere,
// se https://www.gnu.org/licenses/agpl-3.0.html

/* [SVG] */
svg_file = "jallapepperkake.svg";
// Skalering av SVG-en (1 = mm som i fila)
svg_scale = 1.0;

/* [Form] */
// Total høyde på forma, inkludert flens (mm)
height = 15;
// Veggtykkelse (mm)
wall = 1.2;
// Tykkelse helt ytterst på skjærekanten (mm)
edge_wall = 0.5;
// Høyde på den avsmalnende skjærekanten (mm)
edge_height = 3;

/* [Trykkflate] */
// Bredde på den flate trykkflaten utenfor veggen (mm)
flange_width = 5;
// Tykkelse på trykkflaten (mm)
flange_thickness = 2;
// Størrelse på fasen mellom trykkflaten og veggen (mm, 0 = ingen)
chamfer = 3;

/* [Hidden] */
$fn = 32;
eps = 0.01;

assert(edge_wall <= wall, "edge_wall kan ikke være større enn wall");
assert(chamfer <= flange_width, "chamfer kan ikke være større enn flange_width");
assert(flange_thickness + chamfer + edge_height <= height,
       "height er for lav for flens + fase + skjærekant");

module shape() {
    scale(svg_scale) {
        import(svg_file, center = true);
    }
}

module outline(r) {
    offset(r = r) {
        shape();
    }
}

// Utvider omrisset lineært med høyden: fra r0 ved z=0 til r0+dr ved z=h
module tapered(r0, dr, h) {
    if (dr <= 0) {
        linear_extrude(h) {
            outline(r0);
        }
    } else {
        minkowski() {
            linear_extrude(eps) {
                outline(r0);
            }
            cylinder(h = h - eps, r1 = 0, r2 = dr, $fn = 16);
        }
    }
}

module cookie_cutter() {
    wall_h = height - flange_thickness - chamfer - edge_height;

    difference() {
        union() {
            // Trykkflate
            linear_extrude(flange_thickness) {
                outline(wall + flange_width);
            }

            // Fase mellom trykkflate og vegg
            if (chamfer > 0) {
                translate([0, 0, flange_thickness + chamfer]) {
                    mirror([0, 0, 1]) {
                        tapered(wall, chamfer, chamfer + eps);
                    }
                }
            }

            // Vegg
            translate([0, 0, flange_thickness + chamfer - eps]) {
                linear_extrude(wall_h + 2 * eps) {
                    outline(wall);
                }
            }

            // Avsmalnende skjærekant
            translate([0, 0, height]) {
                mirror([0, 0, 1]) {
                    tapered(edge_wall, wall - edge_wall, edge_height + eps);
                }
            }
        }
        // Hullet i midten - forma er åpen hele veien gjennom
        translate([0, 0, -1]) {
            linear_extrude(height + 2) {
                shape();
            }
        }
    }
}

cookie_cutter();
