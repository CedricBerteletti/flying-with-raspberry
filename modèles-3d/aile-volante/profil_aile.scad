// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <BOSL2/std.scad>
include <BOSL2/nurbs.scad>
include <parametres.scad>


module profil_aile() {
    //cube([pas_integration, demi_aile_largeur, demi_aile_hauteur], center=false);
    tab_profil = [
        // Profil inférieur
        [0, 0.1*demi_aile_hauteur],
        [-0.1*demi_aile_largeur, 0],
        [-0.3*demi_aile_largeur, 0.3*demi_aile_hauteur],
        [-0.9*demi_aile_largeur, 0],
        [-demi_aile_largeur, 0],
        // Profil supérieur
        [-0.5*demi_aile_largeur, 0.9*demi_aile_hauteur],
        [-0.25*demi_aile_largeur, demi_aile_hauteur],
        [-0.1*demi_aile_largeur, demi_aile_hauteur*0.85],
        ];
    profil = nurbs_curve(tab_profil, 2, type="closed");
    translate([0, demi_aile_largeur, 0])
        rotate([90, 0, 90])
            linear_extrude(height = pas_integration, center = true)
                polygon(profil);
}

//profil_aile();