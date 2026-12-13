// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <demi_aile_brute.scad>
include <moteur.scad>
include <parametres.scad>


module demi_aile_integree() {
    difference() {
        union() {
            demi_aile_brute();
            moteur_nacelle();
        }
        moteur_trou();
    }
}

// demi_aile_integree();