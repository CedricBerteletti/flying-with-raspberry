// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <parametres.scad>

module moteur_trou() {
    rotate([90-moteur_inclinaison, 0, 00])
        translate([moteur_pos_rel_longueur*demi_aile_longueur,
            demi_aile_hauteur*moteur_pos_rel_hauteur,
            -demi_aile_largeur*0.3])
            cylinder(h=2*demi_aile_largeur, r1=moteur_trou_rayon, r2=moteur_trou_rayon, center=true, $fn=30);
}

module moteur_nacelle() {
    difference() {
        rotate([90-moteur_inclinaison, 0, 0])
            translate([moteur_pos_rel_longueur*demi_aile_longueur,
                demi_aile_hauteur*moteur_pos_rel_hauteur,
                -demi_aile_largeur*0.40])
                cylinder(h=moteur_longueur, r1=moteur_baie_rayon, r2=moteur_baie_rayon, center=true, $fn=30);
        rotate([90-moteur_inclinaison, 0, 0])
            translate([moteur_pos_rel_longueur*demi_aile_longueur,
                demi_aile_hauteur*(moteur_pos_rel_hauteur+0.1),
                -demi_aile_largeur*0.25])
                cube([2*moteur_baie_rayon, 2*moteur_baie_rayon, moteur_longueur], center=true);
    }
}

// difference() {
//     moteur_nacelle();
//     moteur_trou();
// }