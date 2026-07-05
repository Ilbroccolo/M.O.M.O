// front_bezel_v3.scad
include <../core/globals.scad>
include <../core/utils.scad>

module front_bezel_v3() {
    color("DimGray")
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
                // Foro interno
                translate([width/2 - (sunton_w + 0.5)/2, height/2 - (sunton_h + 0.5)/2, depth - shell_thickness - epsilon])
                rounded_box(sunton_w + 0.5, sunton_h + 0.5, epsilon, 4);
                
                // Foro esterno (smusso)
                translate([width/2 - (sunton_w - 2)/2, height/2 - (sunton_h - 2)/2, depth + epsilon])
                rounded_box(sunton_w - 2, sunton_h - 2, epsilon, 4);
            }
            
            // --- GROOVE (Scanalatura) per il Lip della main_shell ---
            // Sottraiamo l'anellino che sporge dalla main_shell
            translate([wall_thickness/2, wall_thickness/2, depth - shell_thickness - epsilon])
            difference() {
                rounded_box(width - wall_thickness, height - wall_thickness, 1.5 + epsilon, max(1, corner_radius - wall_thickness/2));
                translate([wall_thickness/2, wall_thickness/2, -epsilon])
                rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 1.5 + 3*epsilon, max(1, corner_radius - wall_thickness));
            }
        }
        
        // Bordo interno per tenere fermo lo schermo a incastro (Press-Fit)
        translate([width/2, height/2, depth - shell_thickness - 1.5])
        difference() {
            // Centriamo il rounded_box estero
            translate([-(sunton_w + 4)/2, -(sunton_h + 4)/2, 0])
            rounded_box(sunton_w + 4, sunton_h + 4, 1.5, 4);
            
            // Il cube center=true è già centrato sull'origine corrente
            translate([0, 0, -epsilon])
            cube([sunton_w, sunton_h, 1.5 + 2*epsilon], center=true);
        }
    }
}
