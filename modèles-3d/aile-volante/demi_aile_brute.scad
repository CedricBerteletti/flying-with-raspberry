// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <BOSL2/std.scad>
include <BOSL2/nurbs.scad>
include <parametres.scad>
include <../extrude.scad>
include <profil_aile.scad>



// Points de parcours des nurbs
u = [ for (i = [0 : nb_pas*2]) i/(nb_pas*2) ];


// Évolution de l'échelle verticale (demi_aile_hauteur) de l'aile le long de l'extrusion
tab_echelle_z = [
    [0, 1.0],
    [0.01, 1.0],
    [0.05, 0.95],
    [0.15, 0.6],
    [moteur_pos_rel_longueur-0.05, 0.6],
    [moteur_pos_rel_longueur, 0.8],
    [moteur_pos_rel_longueur+0.05, 0.6],
    [moteur_pos_rel_longueur+0.1, 0.4],
    [moteur_pos_rel_longueur+0.2, 0.2],
    [0.8, 0.2],
    [winglet_pos_rel_longueur, 0.2],
    [0.99, 0.1],
    [1.0, 0]
];


// Évolution de l'échelle horizontale (demi_aile_largeur) de l'aile le long de l'extrusion
tab_echelle_y = [
    [0, 1.0],
    [0.01, 1.0],
    [0.05, 0.95],
    [0.15, 0.64],
    [moteur_pos_rel_longueur-0.05, 0.64],
    [moteur_pos_rel_longueur, 0.68],
    [moteur_pos_rel_longueur+0.05, 0.70],
    [moteur_pos_rel_longueur+0.1, 0.70],
    [(moteur_pos_rel_longueur+winglet_pos_rel_longueur)/2, 0.60],
    [winglet_pos_rel_longueur-0.1, 0.5],
    [winglet_pos_rel_longueur, 0.5],
    [1.0, 0.1]
];

// Évolution de la translation verticale (demi_aile_hauteur) de l'aile le long de l'extrusion
tab_trans_y = [
    [0, 0],
    [0.05, 0],
    [0.15, demi_aile_largeur*0.25],
    [moteur_pos_rel_longueur, demi_aile_largeur*0.15],
    [moteur_pos_rel_longueur+0.1, demi_aile_largeur*(moteur_pos_rel_longueur)],
    [0.5, demi_aile_largeur/2],
    [winglet_pos_rel_longueur-0.1, demi_aile_retrait_au_winglet*(winglet_pos_rel_longueur-0.1)],
    [winglet_pos_rel_longueur, demi_aile_retrait_au_winglet*winglet_pos_rel_longueur],
    [1.0, demi_aile_retrait_au_winglet*1.35]
];

// Évolution de la translation horizontale (demi_aile_largeur) de l'aile le long de l'extrusion
tab_trans_z = [
    [0, 0.0],
    [0.05, 0.0],
    [moteur_pos_rel_longueur, 0.0],
    [winglet_pos_rel_longueur-0.1, demi_aile_hauteur*0.1],
    [winglet_pos_rel_longueur, demi_aile_hauteur*0.1],
    [1.0, demi_aile_hauteur*winglet_pos_rel_hauteur]
];

module demi_aile_brute () {
    rotate([90, 0, 90]) 
        extrude_selon_z(demi_aile_longueur, nb_pas, points_profil_aile(),
            tab_echelle_y, tab_echelle_z, tab_trans_y, tab_trans_z,
            afficher_profils=afficher_profils);
}

//demi_aile_brute();




