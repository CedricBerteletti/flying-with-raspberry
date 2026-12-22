// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <BOSL2/std.scad>
include <BOSL2/nurbs.scad>
include <parametres.scad>


// Points de contrôle du profil
tab_profil = [
    // Profil inférieur
    [0, 0.1*demi_aile_hauteur],
    [0.1*demi_aile_largeur, 0],
    [0.4*demi_aile_largeur, 0.1*demi_aile_hauteur],
    [0.6*demi_aile_largeur, 0.15*demi_aile_hauteur],
    [0.9*demi_aile_largeur, 0],
    [demi_aile_largeur, 0],
    // Profil supérieur
    [0.5*demi_aile_largeur, 0.9*demi_aile_hauteur],
    [0.35*demi_aile_largeur, demi_aile_hauteur],
    [0.2*demi_aile_largeur, demi_aile_hauteur*0.9],
    [0.1*demi_aile_largeur, demi_aile_hauteur*0.70],
];

// Points 2D du contour du profil
function points_profil_aile() = nurbs_curve(tab_profil, 2, type="closed");

module profil_aile() {
    polygon(points_profil_aile());
}

//profil_aile();
