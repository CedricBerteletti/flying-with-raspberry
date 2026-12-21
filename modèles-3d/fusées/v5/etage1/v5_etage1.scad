// @author: Cédric BERTELETTI


include <../parametres.scad>
include <../../aileron.scad>
include <../../propulseurs.scad>


module v5_etage1(aileron=true) {
    difference () {
        union() {
            cylinder(h=hauteur_jupe_etage1,
                r1=diametre_max_etage1/2, r2=diametre_min_etage1/2, center=false, $fn=30);
            cylinder(h=hauteur_etage1,
                r1=diametre_min_etage1/2, r2=diametre_min_etage1/2, center=false, $fn=30);

            if(aileron)
                for (i = [0 : 3]) {
                    rotate([0, 0, i*90])
                        translate([0, -diametre_min_etage1/2, 118])
                            rotate([90, 0, 0])
                                aileron(rayon1=5, epaisseur1=3, largeur1=100,
                                    rayon2=3, epaisseur2=2, largeur2=60,
                                    hauteur=90, angle=50);
            }
        }

        cylinder(h=hauteur_jupe_etage1,
            r1=diametre_max_etage1/2 - epaisseur_paroi,
            r2=diametre_min_etage1/2 - epaisseur_paroi,
            center=false, $fn=30);
        translate([0, 0, -jeu])
            cylinder(h=hauteur_etage1*2,
                r1=diametre_min_etage1/2 - epaisseur_paroi,
                r2=diametre_min_etage1/2 - epaisseur_paroi,
                center=false, $fn=30);

        translate([0, 0, -50]) cube([300, 300, 100], center=true);
    }
}


v5_etage1(aileron=true);
propulseurs_nacelle(diametre_moteur=18, longueur=70);
//translate([0, 0, -20]) color([0,1,0]) propulseurs_nacelle_couvercle(diametre_moteur=18);

