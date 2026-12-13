// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

// Toutes les tailles sont en mm

// Jeu standard des pièces
jeu_standard = 0.5;

// Taille de l'aile
demi_aile_longueur = 1000;
demi_aile_largeur = 700;
demi_aile_hauteur = 120;

// Moteur - Turbine électrique 70mm
moteur_rayon = 70/2;
moteur_longueur = 500;
moteur_trou_rayon = moteur_rayon + jeu_standard;
moteur_pos_rel_longueur = 0.3; // Position du moteur par rapport à la longueur de l'aile
moteur_pos_rel_hauteur = 0.46;
moteur_baie_rayon = moteur_trou_rayon+5;
moteur_inclinaison = 2; // Inclinaison du moteur par rapport à l'axe de l'aile (en degrés)


// Intégration (pour l'extrusion de l'aile)
pas_integration = 10;
nb_pas = demi_aile_longueur/pas_integration;

// Permet d'avoir une vue éclatée de l'aile pour visualiser les différentes sections
eclate = 0;
