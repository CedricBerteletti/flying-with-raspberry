// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <parametres.scad>


moteur_incl_tot = moteur_inclinaison - 90;

module moteur_trou() {
    translate([0,
        -moteur_longueur*0.5,
        -moteur_trou_rayon*0.15])
        rotate([moteur_incl_tot, 0, 0])
            cylinder(h=2*demi_aile_largeur, r1=moteur_trou_rayon, r2=moteur_trou_rayon, center=false, $fn=30);
}

module moteur_primitive() {
    rotate([moteur_incl_tot, 0, 0])
        cylinder(h=moteur_longueur, r1=moteur_baie_rayon, r2=moteur_baie_rayon, center=false, $fn=30);
}

module moteur_echappement() {
    translate([0,
        moteur_longueur*1.0,
        moteur_baie_rayon*0.6])
        rotate([moteur_incl_tot, 0, 0])
            cube([2*moteur_baie_rayon, 2*moteur_baie_rayon, moteur_longueur], center=true);
}   

module moteur_nacelle() {
    difference() {
        moteur_primitive();
        moteur_echappement();
        moteur_trou();
    }
} 

module moteur_integre() {
    moteur_nacelle();
}

//moteur_primitive();
//moteur_echappement();
//moteur_trou();
// difference() {
//     moteur_nacelle();
//     moteur_trou();
// }
//moteur_integre();
