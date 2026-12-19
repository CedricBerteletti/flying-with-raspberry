// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI


// Extrusion selon l'axe x
// Relie par un solide unique (skin) les sections obtenues en mettant à l'échelle
// et en translatant le profil (liste de points 2D) le long de l'axe x.

// Échelle minimale d'une section, pour éviter une épaisseur nulle en bout d'extrusion
echelle_min = 0.01;

// Épaisseur (selon x) des profils affichés en mode afficher_profils
epaisseur_profil = 0.5;

// afficher_profils (facultatif) : si vrai, affiche les profils calculés à chaque pas
// au lieu du volume complet (utile pour le débogage)
module extrude_selon_x(longueur, nb_pas, profil, tab_echelle_y, tab_echelle_z, tab_trans_y, tab_trans_z, afficher_profils=false) {

    courbe_echelle_y = nurbs_curve(tab_echelle_y, 2, u=u);
    courbe_echelle_z = nurbs_curve(tab_echelle_z, 2, u=u);
    courbe_trans_y = nurbs_curve(tab_trans_y, 2, u=u);
    courbe_trans_z = nurbs_curve(tab_trans_z, 2, u=u);

    sections = [
        for (i = [0 : nb_pas])
            let(
                pos_rel = i/nb_pas,
                echelle_y = max(echelle_min, lookup(pos_rel, courbe_echelle_y)),
                echelle_z = max(echelle_min, lookup(pos_rel, courbe_echelle_z)),
                trans_y = lookup(pos_rel, courbe_trans_y),
                trans_z = lookup(pos_rel, courbe_trans_z)
            )
            [for (p = profil) [pos_rel*longueur, p[0]*echelle_y + trans_y, p[1]*echelle_z + trans_z]]
    ];

    if (afficher_profils) {
        // Chaque section est une tranche fine : on repasse en 2D (y, z) puis on
        // replace le polygone dans le plan yz, à sa position x
        for (section = sections)
            translate([section[0][0], 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(epaisseur_profil)
                        polygon([for (p = section) [p[1], p[2]]]);
    } else {
        skin(sections, slices=0, method="direct");
    }
}
