// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <BOSL2/std.scad>
include <BOSL2/nurbs.scad>
include <parametres.scad>
include <profil_aile.scad>



// Points de parcours des nurbs
u = [ for (i = [0 : nb_pas*2]) i/(nb_pas*2) ];


// Évolution de l'échelle verticale (demi_aile_hauteur) de l'aile le long de l'extrusion

tab_echelle_z = [[0, 1.0],
[0.05, 0.95],
[0.15, 0.6],
[moteur_pos_rel_longueur-0.05, 0.6],
[moteur_pos_rel_longueur, 0.8],
[moteur_pos_rel_longueur+0.05, 0.5],
[moteur_pos_rel_longueur+0.1, 0.3],
[0.8, 0.1],
[0.95, 0.09],
[1.0, 0]];

courbe_echelle_z = nurbs_curve(tab_echelle_z,2,u=u);

// Debug / visualisation

control=[for (i = [0 : len(tab_echelle_z)-1])
    [tab_echelle_z[i][0]*1000, tab_echelle_z[i][1]*100] ];
curve = nurbs_curve(control,2,splinesteps=16);
pts = nurbs_curve(control,2,u=[0.537]);
//stroke(curve, 5);
//color("red")move_copies(pts) circle(r=1.5,$fn=16);


// Évolution de l'échelle horizontale (demi_aile_largeur) de l'aile le long de l'extrusion

tab_echelle_y = [[0, 1.0],
[0.05, 1.05],
[0.15, 0.85],
[moteur_pos_rel_longueur-0.05, 0.93],
[moteur_pos_rel_longueur, 0.95],
[moteur_pos_rel_longueur+0.05, 0.93],
[1.0, 0.5]];

courbe_echelle_y = nurbs_curve(tab_echelle_y,2,u=u);



//  la fonction point_plus_proche permet de trouver le point d'une liste ayant l'abscisse la plus proche de celle passée en paramètre.
function point_plus_proche(courbe, x, i=0, meilleur=undef) =
    len(courbe) == 0 ? undef :
    i >= len(courbe) ? meilleur :
    point_plus_proche(
        courbe,
        x,
        i + 1,
        is_undef(meilleur) || abs(courbe[i][0] - x) < abs(meilleur[0] - x)
            ? courbe[i]
            : meilleur
    );


module demi_aile_brute () {
    union() {
        for (i = [0 : nb_pas - 1]) {
            index = i/nb_pas;

            translate([i * (pas_integration+eclate), -index*demi_aile_largeur/2, 0])
                scale([1,
                    point_plus_proche(courbe_echelle_y, index)[1],
                    point_plus_proche(courbe_echelle_z, index)[1]])
                    profil_aile();
        }
    }
}

//demi_aile_brute();




