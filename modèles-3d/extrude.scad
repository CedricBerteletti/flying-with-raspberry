// @author: Cédric BERTELETTI


// Extrusion selon l'axe z
// Relie par un solide unique (skin) les sections obtenues en mettant à l'échelle
// et en translatant le profil (liste de points 2D) le long de l'axe z.

// Échelle minimale d'une section, pour éviter une épaisseur nulle en bout d'extrusion
echelle_min = 0.01;

// Épaisseur (selon z) des profils affichés en mode afficher_profils
epaisseur_profil = 0.5;

// afficher_profils (facultatif) : si vrai, affiche les profils calculés à chaque pas
// au lieu du volume complet (utile pour le débogage)
module extrude_selon_z(longueur, nb_pas, profil, tab_echelle_x, tab_echelle_y, tab_trans_x, tab_trans_y, afficher_profils=false) {

    courbe_echelle_x = nurbs_curve(tab_echelle_x, 2, u=u);
    courbe_echelle_y = nurbs_curve(tab_echelle_y, 2, u=u);
    courbe_trans_x = nurbs_curve(tab_trans_x, 2, u=u);
    courbe_trans_y = nurbs_curve(tab_trans_y, 2, u=u);

    sections = [
        for (i = [0 : nb_pas])
            let(
                pos_rel = i/nb_pas,
                echelle_x = max(echelle_min, lookup(pos_rel, courbe_echelle_x)),
                echelle_y = max(echelle_min, lookup(pos_rel, courbe_echelle_y)),
                trans_x = lookup(pos_rel, courbe_trans_x),
                trans_y = lookup(pos_rel, courbe_trans_y)
            )
            [for (p = profil) [p[0]*echelle_x + trans_x, p[1]*echelle_y + trans_y, pos_rel*longueur]]
    ];

    if (afficher_profils) {
        // Chaque section est une tranche fine : on repasse en 2D (x, y) puis on
        // replace le polygone dans le plan xy, à sa position z
        for (section = sections)
            translate([0, 0, section[0][2]])
                    linear_extrude(epaisseur_profil)
                        polygon([for (p = section) [p[0], p[1]]]);
    } else {
        skin(sections, slices=0, method="direct");
    }
}
