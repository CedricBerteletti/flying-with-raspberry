// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <demi_aile_brute.scad>
include <moteur.scad>
include <parametres.scad>


bloc_moteur_trans_x = demi_aile_longueur*moteur_pos_rel_longueur;
bloc_moteur_trans_y = demi_aile_largeur*0.19;
bloc_moteur_trans_z = demi_aile_hauteur*0.3;

module demi_aile_integree() {
    difference() {
        union() {
            demi_aile_brute();
            translate([bloc_moteur_trans_x,
                bloc_moteur_trans_y,
                bloc_moteur_trans_z])
                moteur_nacelle();
        }
        translate([bloc_moteur_trans_x,
            bloc_moteur_trans_y,
            bloc_moteur_trans_z])
            moteur_trou();
    }
}

//demi_aile_integree();