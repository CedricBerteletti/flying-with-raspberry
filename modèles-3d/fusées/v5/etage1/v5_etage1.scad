// @author: Cédric BERTELETTI


include <BOSL2/std.scad>
include <BOSL2/screws.scad>
include <../../../commun_visserie.scad>
include <../../aileron.scad>
include <../../propulseurs.scad>
include <../parametres.scad>



module v5_etage1(aileron=true) {
    rmax_ext = etage1_diametre_max/2;
    rmin_ext = etage1_diametre_min/2;
    rmin_int = rmin_ext - epaisseur_paroi;

    union() {
        difference () {
            union() {
                // Jupe
                cylinder(h=etage1_jupe_hauteur,
                    r1=rmax_ext, r2=rmin_ext, center=false, $fn=30);
                // Corps supérieur externe
                cylinder(h=etage1_hauteur,
                    r1=rmin_ext, r2=rmin_ext, center=false, $fn=30);
                // Interstage
                cylinder(h=etage1_hauteur+25,
                    r1=rmin_int - jeu,
                    r2=rmin_int - jeu, center=false, $fn=30);

                if(aileron)
                    for (i = [0 : 3]) {
                        rotate([0, 0, i*90])
                            translate([0, -rmin_ext, 118])
                            rotate([90, 0, 0])
                            aileron(rayon1=5, epaisseur1=3, largeur1=100,
                                rayon2=3, epaisseur2=2, largeur2=60,
                                hauteur=90, angle=50);
                }
            }

            // Découpe pour l'intérieur de la jupe
            cylinder(h=etage1_jupe_hauteur,
                r1=rmax_ext - epaisseur_paroi,
                r2=rmin_int,
                center=false, $fn=30);
            // Découpe pour le corps interne supérieur
            translate([0, 0, -jeu])
                cylinder(h=100,
                    r1=rmin_int,
                    r2=rmin_int,
                    center=false, $fn=30);
            cylinder(h=etage1_hauteur*2,
                r1=rmin_ext - 2*epaisseur_paroi - jeu,
                r2=rmin_ext - 2*epaisseur_paroi - jeu,
                center=false, $fn=30);

            translate([0, 0, -50]) cube([300, 300, 100], center=true);
        }

        translate([rmin_int-5, 0, etage1_fixation_moteurs_hauteur])
            rotate([0, 90, 0])
            m8_plot_fixation();
        translate([-rmin_int+5, 0, etage1_fixation_moteurs_hauteur])
            rotate([0, 90, 0])
            m8_plot_fixation();
    }
}


// Debug
v5_etage1(aileron=true);
if(false) {
    v5_etage1(aileron=true);

    propulseurs_x7_nacelle(diametre_moteur=18, longueur=70);
    translate([0, 0, -50])
        color([0,1,0])
        propulseurs_x7_nacelle_couvercle(diametre_moteur=18);

    translate([0,0,78]) cylinder(h=50, r=8, center=false, $fn=30);

    translate([0, 0, etage1_fixation_moteurs_hauteur])
        color([1,0,0])
        rotate([0, 90, 0])
        screw("M8", head="none", length=etage1_diametre_min - 2*epaisseur_paroi);
}