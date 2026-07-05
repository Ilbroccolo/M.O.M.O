// main_shell_v5.scad
include <../core/globals.scad>
include <../core/utils.scad>

module main_shell_v5() {
    color("DimGray")
    union() {
        difference() {
            union() {
                pebble_box(width, height, depth, corner_radius);
                
                // --- RINFORZO PER MOSCHETTONE ALL'ANGOLO ---
                // Aggiungiamo materiale attorno al foro nell'angolo interno
                translate([width - 8, height - 8, shell_thickness])
                cylinder(r=6, h=depth - shell_thickness, $fn=30);
                
                // Mensole interne per il vassoio
                translate([wall_thickness, wall_thickness, 15])
                difference() {
                    rounded_box(width - wall_thickness*2, height - wall_thickness*2, 2, corner_radius - wall_thickness);
                    rounded_box(width - wall_thickness*2 - 8, height - wall_thickness*2 - 8, 2 + 2*epsilon, corner_radius - wall_thickness - 2);
                }
                
                // Pilastri angolari rinforzati
                for(x=[8.5, width-8.5]) {
                    for(y=[8.5, height-8.5]) {
                        translate([x, y, 3]) screw_boss(h=10);
                    }
                }
            }
            
            // Svuotamento interno scocca (usiamo un rounded_box per non forare i bordi curvi del case)
            translate([wall_thickness, wall_thickness, shell_thickness])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, depth, max(1, corner_radius - wall_thickness));
            
            // Taglio del fondo per permettere al back_plate di fungere da coperchio
            translate([-epsilon, -epsilon, -epsilon])
            cube([width + 2*epsilon, height + 2*epsilon, shell_thickness + epsilon]);
            
            // Scasso per il pannello bottoni superiore (asola dritta per la rotella piccola)
            translate([15, height - 4.8 + epsilon, depth/2 - 8])
            cube([75, 5, 16]);
            
            // --- FORO MOSCHETTONE ALL'ANGOLO ---
            // Asola passante nell'angolo in alto a destra, buca sia il case che il rinforzo
            translate([width - 8, height - 8, -1])
            cylinder(r=3, h=depth + 2, $fn=30);
        }
        
        // --- BINARI A SCIVOLO (SLIDING RAILS) PER IL PANNELLO BOTTONI ---
        // Guide a "L" che tengono fermo il pannello lateralmente e frontalmente
        // Binario Sinistro (X=11)
        translate([11, height - 5, depth/2 - 8])
        difference() {
            cube([3, 2.6, 16]); // Blocco solido
            translate([1.5, -epsilon, -epsilon]) cube([2, 2.2, 16 + 2*epsilon]); // Scanalatura in cui scorre la flangia
        }
        
        // Binario Destro (X=91)
        translate([91, height - 5, depth/2 - 8])
        difference() {
            cube([3, 2.6, 16]); 
            translate([-0.5, -epsilon, -epsilon]) cube([2, 2.2, 16 + 2*epsilon]); 
        }
        
        // Denti di incastro (snap bumps) aggiunti alla fine per non essere tagliati dallo svuotamento
        translate([width/2, height - wall_thickness, 16.5]) snap_bump(r=1.2);
        translate([wall_thickness, height/2, 16.5]) snap_bump(r=1.2);
        translate([width - wall_thickness, height/2, 16.5]) snap_bump(r=1.2);
        translate([width/2, wall_thickness, 16.5]) snap_bump(r=1.2);
    }
}
