// @author: Cédric BERTELETTI


include <BOSL2/std.scad>
include <BOSL2/screws.scad>
include <commun.scad>


module m2_trou_vis(hauteur=10) {
    cylinder(h=hauteur, r1=1, r2=1, center=true, $fn=30);
}

module m2_trou_insert(hauteur=10) {
    cylinder(h=hauteur, r1=1.6, r2=1.6, center=true, $fn=30);
}

module m3_trou_vis(hauteur=10) {
    cylinder(h=hauteur, r1=1.5, r2=1.5, center=true, $fn=30);
}

module m3_trou_insert(hauteur=10) {
    cylinder(h=hauteur, r1=2, r2=2, center=true, $fn=30);
}

module m8_vis(longueur=10) {
    screw("M8", head="none", length=longueur);
}

module m8_ecrou(longueur_blocage=0) {
    union() {
        nut("M8", shape="hex", thickness="normal");
        if(longueur_blocage > 0)
            translate([0, 0, 1])                
            difference() {
                cylinder(h=5+longueur_blocage, r1=5, r2=5, center=false, $fn=30);
                cylinder(h=5+longueur_blocage, r1=4+jeu, r2=4+jeu, center=false, $fn=30);
            }
    }
}

module m8_plot_fixation(epaisseur=10) {
    cube([20,20,epaisseur], center=true);
}

//m2_trou_vis();
//m8_vis(90);
//m8_ecrou(5);

