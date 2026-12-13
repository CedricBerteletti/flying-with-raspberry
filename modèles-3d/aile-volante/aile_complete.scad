// @author: Cédric BERTELETTI
// @author: Ulysse BERTELETTI

include <demi_aile_integree.scad>


module aile_complete() {
    union() {
        demi_aile_integree();
        mirror([1, 0, 0])
            demi_aile_integree();
    }
}

aile_complete();