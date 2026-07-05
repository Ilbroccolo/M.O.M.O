// front_bezel.scad
include <../core/globals.scad>
include <../core/utils.scad>

module front_bezel() {
    color("DimGray") // Colore grigio come la scocca
    union() {
        difference() {
            // Guscio frontale
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                translate([0, 0, depth - shell_thickness])
                cube([width, height, shell_thickness]);
            }
            
            // Buco per lo schermo edge-to-edge con angoli arrotondati
            hull() {
                // Foro interno largo per accogliere il display
                translate([width/2 - (sunton_w + 0.5)/2, height/2 - (sunton_h + 0.5)/2, depth - shell_thickness - epsilon])
                rounded_box(sunton_w + 0.5, sunton_h + 0.5, epsilon, 4);
                
                // Foro esterno più stretto per trattenere il vetro (smusso)
                translate([width/2 - (sunton_w - 2)/2, height/2 - (sunton_h - 2)/2, depth + epsilon])
                rounded_box(sunton_w - 2, sunton_h - 2, epsilon, 4);
            }
        }
        
        // Bordo interno per tenere fermo lo schermo a incastro (Press-Fit)
        translate([width/2, height/2, depth - shell_thickness - 1.5])
        difference() {
            // Centriamo il rounded_box
            translate([-(sunton_w + 4)/2, -(sunton_h + 4)/2, 0])
            rounded_box(sunton_w + 4, sunton_h + 4, 1.5, 4);
            
            // Il cube center=true è già centrato sull'origine corrente
            translate([0, 0, -epsilon])
            cube([sunton_w, sunton_h, 1.5 + 2*epsilon], center=true);
        }
    }
}
