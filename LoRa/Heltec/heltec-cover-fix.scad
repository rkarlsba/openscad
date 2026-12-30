/* Vim modline {{{
 * vim:ts=4:sw=4:sts=4:et:ai:si:fdm=marker:tw=80
 * }}} */
/* Documentation and credits {{{
 *
 * lora-adapterring.scad
 *
 * INTRODUCTION AND NAME
 *
 * CHANGELOG
 *
 * v0.1.0, 2026-07-08:
 *   Initial version
 *
 * Written by Roy Sigurd Karlsbakk <roy@karlsbakk.net>.
 *
 * GENERAL PERFORMANCE NOTE:
 *
 * If you are running OpenSCAD (since more software supports scad these days,
 * after all) and have set 3D Rendering backend to CGAL, the rendering of a
 * large box will take a long time, as in possibly hours. Just don't do it.
 * Upgrade to something recent, even though it's not "stable" and change that
 * setting to "Manifold". It'll speed up rendering by an order of magnitude (or
 * three). If your OpenSCAD doesn't support manifold, it's too old, and that
 * fact is still true if it's the latest release for your platform. At the time
 * of writing this, that version is from back in january 2021 and a *lot* has
 * happened since. Go to https://openscad.org/downloads.html and Scroll down to
 * Development Snapshots and find the latest for your platform. It'll be better,
 * faster, cooler, and probably just as stable as the "stable" release you've
 * been using till now, and *way* fast. I'm not kidding.
 *
 * }}} */
// Libs {{{

// use <nuts_and_bolts_v1.9.6.scad>

include <BOSL2/std.scad>
include <BOSL2/screws.scad>

// }}}
// Resolution {{{

$fn = 0;   // fixed number of fragments
$fs = 0.5; // minimum fragment size (linear)
$fa = 3;   // minimum fragment angle (angular)

// }}}
// Variables {{{

debug = true; // Turn this off for producion

colour = $preview ? "red" : "#cccccc";

//front_cover_filename = "heltec-v4-case-front-cover.stl";
//back_cover_filename = "heltec-v4-case-back-cover.stl";

front_cover_filename = "heltec-v4-case-front-cover-simplified1.stl";
back_cover_filename = "heltec-v4-case-back-cover-simplified1.stl";

//front_cover_filename = "heltec-v4-case-front-cover-simplified2.stl";
//back_cover_filename = "heltec-v4-case-back-cover-simplified2.stl";

kildehoyde = 8.1;
kiledybde = 5;

// }}}
// Debug {{{

if (debug) {
    //echo(str("nub_vpos_from_h is ", nub_vpos_from_h));
    //echo(str("nub_vpos is ", nub_vpos));
    //echo(str("ring_height is ", ring_height));
}

// }}}
// module jalladrit(asdf=0) {{{

module jalladrit(asdf) {
}

// }}}
// module kile() {{{

module kile(hoyde, dybde, bredde=0, retning=RIGHT) {
    //bredde  = 8;  // bredden på kilen
    //dybde   = 5;  // hvor langt kilen går ut på plata
    //hoyde   = 5; // hvor høyt den går opp på veggen
    _bredde = bredde == 0 ? dybde : bredde;

    echo(str("(hoyde,dybde,bredde) == (", hoyde, ", ", dybde, ", ", _bredde, ")"));
    translate([0,hoyde/2+1,0]) {
        rotate([90, 0, 0]) {
            linear_extrude(hoyde) {
                if (retning == RIGHT) {
                    polygon([
                        [0, 0],
                        [0, _bredde],
                        [dybde, 0]
                    ]);
                } else if (retning == LEFT) {
                    polygon([
                        [0, 0],
                        [dybde, 0],
                        [dybde, _bredde]
                    ]);
                } else {
                    assert(false,"Liker ikke den retninga der");
                }
            }
        }
    }
}

/*
*/

// }}}
// module front_cover(filename, tykkelse) {{{

module front_cover(filename, tykkelse) {
    union() {
        import(filename);
        translate([-35.2,-7.3,0]) {
            color(colour) {
                cube([2.5,19,tykkelse]);
                translate([-2.75,kildehoyde-2.1,tykkelse]) {
                    kile(kildehoyde, kiledybde);
                }
                translate([68.6,-3.56,tykkelse]) {
                    kile(kildehoyde, kiledybde, retning=LEFT);
                }
            }
        }
    }
}

// }}}
// module back_cover(filename, tykkelse) {{{

module back_cover(filename, tykkelse) {
    union() {
        import(filename);
        translate([0,0,0]) {
            color(colour) {
                translate([33.53,-2.24,tykkelse]) {
                    kile(kildehoyde-.1, kiledybde, retning=LEFT);
                }
            }
        }
        translate([0,0,0]) {
            color(colour) {
                translate([-38.18,-2.24,tykkelse]) {
                    kile(kildehoyde-.1, kiledybde, retning=RIGHT);
                }
            }
        }
    }
}

// }}}
// main() {{{

render(convexity=4){
    back_cover(filename=back_cover_filename, tykkelse=2);
    translate([0,-30,0]) {
        // front_cover(filename=front_cover_filename, tykkelse=3);
    }
}

// }}}
