// @author: Cédric BERTELETTI

jeu = 0.1;

module marque(taille=2,profondeur=1) {
        linear_extrude(profondeur)
            polygon([[0, 0], [-taille, -taille], [taille, -taille]]);
}

//marque();