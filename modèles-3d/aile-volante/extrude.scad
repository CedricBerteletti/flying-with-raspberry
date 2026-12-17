// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI


// Extrusion selon l'axe x

module extrude_selon_x(forme, longueur, nb_pas, eclate, tab_echelle_y, tab_echelle_z, tab_trans_y, tab_trans_z) {

    courbe_echelle_y = nurbs_curve(tab_echelle_y, 2, u=u);
    courbe_echelle_z = nurbs_curve(tab_echelle_z, 2, u=u);
    courbe_trans_y = nurbs_curve(tab_trans_y, 2, u=u);
    courbe_trans_z = nurbs_curve(tab_trans_z, 2, u=u);

    pas_integration = longueur / nb_pas;    

    union() {
        for (i = [0 : nb_pas - 1]) {
            pos_rel = i/nb_pas;

            translate([i * (pas_integration+eclate),
                point_plus_proche(courbe_trans_y, pos_rel)[1],
                point_plus_proche(courbe_trans_z, pos_rel)[1]])
                scale([1,
                    point_plus_proche(courbe_echelle_y, pos_rel)[1],
                    point_plus_proche(courbe_echelle_z, pos_rel)[1]])
                    profil_aile();
        }
    }

}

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