// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

// Toutes les tailles sont en mm

// Jeu standard des pièces
jeu_standard = 0.5;

// Taille de l'aile
demi_aile_longueur = 1200;
demi_aile_hauteur = 150;
demi_aile_largeur = 700;
demi_aile_retrait_au_winglet = demi_aile_largeur*1.2;

// Moteur - Turbine électrique 70mm
moteur_rayon = 70/2;
moteur_longueur = 300;
moteur_trou_rayon = moteur_rayon + jeu_standard;
moteur_pos_rel_longueur = 0.25; // Position du moteur par rapport à la longueur de l'aile
moteur_pos_rel_hauteur = 0.46;
moteur_baie_rayon = moteur_trou_rayon+5;
moteur_inclinaison = 2; // Inclinaison du moteur par rapport à l'axe de l'aile (en degrés)

// Winglet - Partie arrière de l'aile
winglet_pos_rel_longueur = 0.9; // Position du winglet par rapport à la longueur de l'aile
winglet_pos_rel_hauteur = 0.5; // Position du winglet par rapport à la hauteur de l'aile

// Intégration (pour l'extrusion de l'aile)
nb_pas = 200;
pas_integration = demi_aile_longueur/nb_pas;

// Permet d'avoir une vue éclatée de l'aile pour visualiser les différentes sections
eclate = 0;
