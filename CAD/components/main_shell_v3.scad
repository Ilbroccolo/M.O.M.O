// main_shell_v3.scad
include <../core/globals.scad>
include <../core/utils.scad>

module main_body_v3() {
    color("DimGray")
    union() {
        difference() {
            union() {
                pebble_box(width, height, depth, corner_radius);
                
                // Rinforzo Moschettone
                translate([width - 8, height - 8, shell_thickness])
                cylinder(r=6, h=depth - shell_thickness, $fn=30);
                
                // Supporti per il mid-frame a Z=15
                translate([wall_thickness, wall_thickness, 15])
                difference() {
                    rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 2, max(1, corner_radius - wall_thickness));
                    rounded_box(width - 2*wall_thickness - 6, height - 2*wall_thickness - 6, 3, max(1, corner_radius - wall_thickness - 1));
                }
                
                // Pilastri angolari per le viti (dal retro)
                for(x=[8.5, width-8.5]) {
                    for(y=[8.5, height-8.5]) {
                        translate([x, y, 3]) screw_boss(h=10);
                    }
                }
            }
            
            // Svuotamento principale
            translate([wall_thickness, wall_thickness, shell_thickness])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, depth, max(1, corner_radius - wall_thickness));
            
            // Taglio fondo
            translate([-epsilon, -epsilon, -epsilon])
            cube([width + 2*epsilon, height + 2*epsilon, shell_thickness + epsilon]);
            
            // Scasso per il pannello bottoni superiore
            translate([15, height - 4.8 + epsilon, depth/2 - 8])
            cube([75, 5, 16]);
            
            // Fori microfono (sulla parete superiore, a destra della rotellina)
            translate([100, height - wall_thickness - epsilon, depth/2 - 3])
            rotate([-90, 0, 0])
            cylinder(r=1, h=wall_thickness + 2*epsilon, $fn=15);
            
            translate([105, height - wall_thickness - epsilon, depth/2 - 3])
            rotate([-90, 0, 0])
            cylinder(r=1, h=wall_thickness + 2*epsilon, $fn=15);
            
            // Foro Moschettone
            translate([width - 8, height - 8, -1])
            cylinder(r=3, h=depth + 2, $fn=30);
            
            // Taglio frontale
            translate([0, 0, depth - shell_thickness])
            cube([width, height, shell_thickness]); 
        }
        
        // --- LIPS AGGIUNTI DOPO I TAGLI ---
        // Labbro superiore per front_bezel
        translate([wall_thickness/2, wall_thickness/2, depth - shell_thickness])
        difference() {
            rounded_box(width - wall_thickness, height - wall_thickness, 1.5, max(1, corner_radius - wall_thickness/2));
            translate([wall_thickness/2, wall_thickness/2, -epsilon])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 1.5 + 2*epsilon, max(1, corner_radius - wall_thickness));
        }
        
        // Labbro inferiore per back_plate (Sporge in basso nel coperchio)
        translate([wall_thickness/2, wall_thickness/2, shell_thickness - 1.5])
        difference() {
            rounded_box(width - wall_thickness, height - wall_thickness, 1.5, max(1, corner_radius - wall_thickness/2));
            translate([wall_thickness/2, wall_thickness/2, -epsilon])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 1.5 + 2*epsilon, max(1, corner_radius - wall_thickness));
        }
    }
}
