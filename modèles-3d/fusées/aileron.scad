// @author: Cédric BERTELETTI

include <../commun.scad>


module aileron(rayon1=5, epaisseur1=3, largeur1=50,
rayon2=3, epaisseur2=2, largeur2=30,
hauteur=70, angle=30) {
    hull() {
        decalage = hauteur*tan(angle);

        // Base de l'aileron
        translate([0, -rayon1, 0])
            cylinder(h = jeu, r = rayon1, center=false, $fn=30);
        
        translate([-epaisseur1/2, -largeur1, 0])
            cube([epaisseur1, largeur1, jeu], center=false);

        // Pointe de l'aileron
        translate([0, -rayon2 - decalage, hauteur])
            cylinder(h = jeu, r = rayon2, center=false, $fn=30);
        
        translate([-epaisseur2/2, -largeur2 - decalage, hauteur])
            cube([epaisseur2, largeur2, jeu], center=false);

    }

}

// aileron();

// translate ([50, 0, 0])
//         aileron(rayon1=5, epaisseur1=3, largeur1=60,
//             rayon2=3, epaisseur2=2, largeur2=30,
//             hauteur=70, angle=45);

// translate ([100, 0, 0])
//         aileron(rayon1=5, epaisseur1=3, largeur1=100,
//             rayon2=3, epaisseur2=2, largeur2=60,
//             hauteur=90, angle=50);