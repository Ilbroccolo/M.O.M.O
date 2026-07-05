// main_shell_v7.scad
include <../core/globals.scad>
include <../core/utils.scad>

module main_shell_v7() {
    color("DimGray")
    union() {
        difference() {
            union() {
                pebble_box(width, height, depth, corner_radius);
                
                // --- RINFORZO PER MOSCHETTONE ALL'ANGOLO ---
                translate([width - 8, height - 8, shell_thickness])
                cylinder(r=6, h=depth - shell_thickness, $fn=30);
                
                // Mensole interne per il vassoio
                translate([wall_thickness, wall_thickness, 15])
                difference() {
                    rounded_box(width - wall_thickness*2, height - wall_thickness*2, 2, corner_radius - wall_thickness);
                    rounded_box(width - wall_thickness*2 - 8, height - wall_thickness*2 - 8, 2 + 2*epsilon, corner_radius - wall_thickness - 2);
                }
                
                // --- SUPPORTO SCHERMO (Internal Ledge) ---
                translate([wall_thickness, wall_thickness, depth - 4])
                difference() {
                    rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 2, max(1, corner_radius - wall_thickness));
                    translate([3, 3, -epsilon])
                    rounded_box(width - 2*wall_thickness - 6, height - 2*wall_thickness - 6, 2 + 2*epsilon, max(1, corner_radius - wall_thickness - 3));
                }
            }
            
            // Svuotamento interno scocca
            translate([wall_thickness, wall_thickness, shell_thickness])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, depth, max(1, corner_radius - wall_thickness));
            
            // Taglio del fondo per permettere al back_plate di entrare
            translate([-epsilon, -epsilon, -epsilon])
            cube([width + 2*epsilon, height + 2*epsilon, shell_thickness + epsilon]);
            
            // Scasso per il pannello bottoni superiore
            translate([15, height - 4.8 + epsilon, depth/2 - 8])
            cube([75, 5, 16]);
            
            // --- FORO MOSCHETTONE ALL'ANGOLO ---
            translate([width - 8, height - 8, -1])
            cylinder(r=3, h=depth + 2, $fn=30);
            
            // --- SCANALATURE PER INCASTRI A SCATTO (Snap-Fit Grooves) ---
            translate([width/2 - 10, height - wall_thickness - 1, depth - 1.5]) cube([20, 2, 1]);
            translate([width/2 - 10, wall_thickness - 1, depth - 1.5]) cube([20, 2, 1]);
            
            translate([width/2 - 10, height - wall_thickness - 1, 2.5]) cube([20, 2, 1]);
            translate([width/2 - 10, wall_thickness - 1, 2.5]) cube([20, 2, 1]);
            
            // --- PRY NOTCHES (Fessure di apertura) ---
            translate([width/2 - 3, -epsilon, 0]) cube([6, 2, 2]);
            translate([width/2 - 3, -epsilon, depth - 2]) cube([6, 2, 2]);
            
            // --- V7: GRIGLIA SPEAKER (Lato Destro, in basso) ---
            // Tagliamo delle lamelle per far uscire il suono lateralmente
            // Lo speaker si trova a Y=15 (centro), Z=15. Tagliamo da Y=5 a Y=25.
            for(z=[15.5, 17.0, 18.5]) {
                translate([width - wall_thickness - epsilon, 5, z])
                cube([wall_thickness + 2*epsilon, 20, 1.0]);
            }
            
            // --- V7: FORO MICROFONO (Lato Destro, in alto) ---
            // Il mic si trova a X=100, Y=height-20 (Y=50), Z=15.
            translate([width - wall_thickness - 2, height - 20, 17.0])
            rotate([0, 90, 0])
            cylinder(r=1.0, h=wall_thickness + 4, $fn=20);
        }
        
        // --- BINARI A SCIVOLO PER IL PANNELLO BOTTONI ---
        translate([11, height - 5, depth/2 - 8])
        difference() {
            cube([3, 2.6, 16]); 
            translate([1.5, -epsilon, -epsilon]) cube([2, 2.2, 16 + 2*epsilon]); 
        }
        
        translate([91, height - 5, depth/2 - 8])
        difference() {
            cube([3, 2.6, 16]); 
            translate([-0.5, -epsilon, -epsilon]) cube([2, 2.2, 16 + 2*epsilon]); 
        }
    }
}
