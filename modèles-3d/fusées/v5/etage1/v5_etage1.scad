// @author: Cédric BERTELETTI


include <BOSL2/std.scad>
include <BOSL2/screws.scad>
include <../parametres.scad>
include <../../aileron.scad>
include <../../propulseurs.scad>


module v5_etage1(aileron=true) {
    difference () {
        union() {
            // Jupe
            cylinder(h=hauteur_jupe_etage1,
                r1=diametre_max_etage1/2, r2=diametre_min_etage1/2, center=false, $fn=30);
            // Corps supérieur externe
            cylinder(h=hauteur_etage1,
                r1=diametre_min_etage1/2, r2=diametre_min_etage1/2, center=false, $fn=30);
            // Interstage
            cylinder(h=hauteur_etage1+25,
                r1=diametre_min_etage1/2 - epaisseur_paroi - jeu,
                r2=diametre_min_etage1/2 - epaisseur_paroi - jeu, center=false, $fn=30);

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

        // Découpe pour l'intérieur de la jupe
        cylinder(h=hauteur_jupe_etage1,
            r1=diametre_max_etage1/2 - epaisseur_paroi,
            r2=diametre_min_etage1/2 - epaisseur_paroi,
            center=false, $fn=30);
        // Découpe pour le corps interne supérieur
        translate([0, 0, -jeu])
            cylinder(h=100,
                r1=diametre_min_etage1/2 - epaisseur_paroi,
                r2=diametre_min_etage1/2 - epaisseur_paroi,
                center=false, $fn=30);
        cylinder(h=hauteur_etage1*2,
            r1=diametre_min_etage1/2 - 2*epaisseur_paroi - jeu,
            r2=diametre_min_etage1/2 - 2*epaisseur_paroi - jeu,
            center=false, $fn=30);

        translate([0, 0, -50]) cube([300, 300, 100], center=true);
    }
}


// Debug
if(true) {
    v5_etage1(aileron=true);

    propulseurs_nacelle(diametre_moteur=18, longueur=70);
    translate([0, 0, -50])
        color([0,1,0])
        propulseurs_nacelle_couvercle(diametre_moteur=18);

    translate([0,0,78]) cylinder(h=50, r=8, center=false, $fn=30);

    translate([0, 0, 116])
        color([1,0,0])
        rotate([0, 90, 0])
        screw("M8", head="none", length=diametre_min_etage1 - 2*epaisseur_paroi);
}