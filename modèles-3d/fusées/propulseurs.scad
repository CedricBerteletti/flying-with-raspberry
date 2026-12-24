// @author: Cédric BERTELETTI

include <BOSL2/std.scad>
include <BOSL2/screws.scad>
include <../commun.scad>
include <../commun_visserie.scad>


propulseur_jeu_longeur = 1;
epaisseur_fond = 5;


// Propulseurs unitaires

module propulseur(diametre, longueur) {
    cylinder(h=longueur, r1=diametre/2, r2=diametre/2, center=false, $fn=30);
}

module propulseur_18() {
    propulseur(diametre=18, longueur=70);
}

module propulseur_24() {
    propulseur(diametre=24, longueur=70);
}


// Groupes de propulseurs

module propulseurs_x7(diametre, longueur) {
    // Propulseur central
    propulseur(diametre, longueur);
    // Propulseurs périphériques
    for (i = [0 : 5]) {
        rotate([0, 0, i*360/6])
            translate([diametre, 0, 0])
            propulseur(diametre, longueur);
    }
}

module propulseurs_x7_enveloppe(diametre, longueur) {
    union() {
        propulseurs_x7(diametre, longueur);
        propulseur(diametre*2, longueur);
    }
}

module propulseurs_18_x7() {
    propulseurs_x7(diametre=18, longueur=70);
}

module propulseurs_24_x7() {
    propulseurs_x7(diametre=24, longueur=70);
}


module attache() {
    epaisseur = 4;
    cote = 10;
    difference() {
        union() {
            cylinder(h=4, r1=cote/2, r2=cote/2, center=false, $fn=30);
            translate([cote/2,0,epaisseur/2])
                cube([cote,cote,epaisseur], center=true);
        }
        m3_trou_vis();
    }
}

// Nacelles de propulseurs

module propulseurs_x7_nacelle(diametre_moteur, longueur, epaisseur_paroi = 2) {
    rayon_utile = 3*diametre_moteur/2;
    rayon_externe = rayon_utile + epaisseur_paroi;
    longueur_totale = longueur + epaisseur_fond + propulseur_jeu_longeur + epaisseur_paroi;
    difference() {
        union() {
            cylinder(h=longueur_totale,
                r1=rayon_externe,
                r2=rayon_externe,
                center=false, $fn=30);

            // Vis de fixation de la rotule
            translate([0, 0, longueur_totale])
                rotate([180, 0, 0])
                screw("M8", head="hex", length=15, $fn=30);

            // Attaches
            for (i = [0 : 3]) {
                rotate([0,0,90*i])
                    translate([rayon_utile-3, 0, longueur_totale+5])
                    rotate([0,90,0])
                    attache();
            }
        }

        translate([0, 0, -jeu])
            propulseurs_x7_enveloppe(diametre_moteur, longueur + propulseur_jeu_longeur + epaisseur_paroi + 2*jeu);

        // Trous des inserts des vis
        for (i = [0 : 2]) {
            rotate([0, 0, i*360/3])
                translate([0, rayon_utile-3, 0])
                m2_trou_insert();
        }

        // Couvercle de la nacelle
        cylinder(h=epaisseur_paroi,
            r1=rayon_utile,
            r2=rayon_utile,
            center=false, $fn=30);

        translate([rayon_externe, 0, 5]) rotate([-90, 0, 90]) marque();
    }
}

module propulseurs_x7_nacelle_couvercle(diametre_moteur, epaisseur_paroi = 2) {
    rayon_utile = 3*diametre_moteur/2;
    rayon_externe = rayon_utile - jeu;
    difference() {
        cylinder(h=epaisseur_paroi,
            r1=rayon_externe,
            r2=rayon_externe,
            center=false, $fn=30);

        // Trous des vis
        for (i = [0 : 2]) {
            rotate([0, 0, i*360/3])
                translate([0, rayon_utile-3, 0])
                m2_trou_vis();
        }
        
        translate([rayon_externe-5, 0, 0])
            rotate([0, 0, -90])
            marque();
    }
}


//propulseurs_18_x7();
//rotate([180,0,0]) propulseurs_x7_nacelle(diametre_moteur=18, longueur=70);
//translate([0, 0, -20]) color([0,1,0]) propulseurs_x7_nacelle_couvercle(diametre_moteur=18);
