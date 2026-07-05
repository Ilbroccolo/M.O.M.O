// front_bezel_v4.scad
include <../core/globals.scad>
include <../core/utils.scad>

module front_bezel_v4() {
    color("DimGray")
    union() {
        difference() {
            // Guscio frontale (Intersezione col pebble_box per coerenza perfetta)
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                // Prende solo la parte alta del case (lo spessore del bezel)
                translate([0, 0, depth - shell_thickness])
                cube([width, height, shell_thickness]);
            }
            
            // --- FORO PER IL VETRO DELLO SCHERMO ---
            hull() {
                // Foro interno
                translate([width/2 - 48, height/2 - 26, depth - shell_thickness - epsilon])
                rounded_box(96, 52, epsilon, 3);
                
                // Foro esterno (smusso per design fluido)
                translate([width/2 - 46, height/2 - 24, depth + epsilon])
                rounded_box(92, 48, epsilon, 3);
            }
        }
        
        // --- LABBRO INTERNO A SCOMPARSA (TAPPO) ---
        // Questo bordino sporge verso il basso ed entra DENTRO la main_shell, 
        // così l'esterno rimane perfettamente a filo senza scalini.
        translate([wall_thickness + clearance, wall_thickness + clearance, depth - shell_thickness - 1.5])
        difference() {
            rounded_box(width - 2*(wall_thickness + clearance), height - 2*(wall_thickness + clearance), 1.5 + epsilon, max(1, corner_radius - wall_thickness));
            // Svuotiamo il labbro per far passare lo schermo o i cavi
            translate([wall_thickness, wall_thickness, -epsilon])
            rounded_box(width - 4*wall_thickness, height - 4*wall_thickness, 2, max(1, corner_radius - 2*wall_thickness));
        }
    }
}
