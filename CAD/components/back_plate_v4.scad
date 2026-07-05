// back_plate_v4.scad
include <../core/globals.scad>
include <../core/utils.scad>

module back_plate_v4() {
    color("DimGray")
    union() {
        difference() {
            // Piastra di base
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                cube([width, height, shell_thickness]);
            }
            
            // Svasature per le 4 viti M3 posteriori
            for(x=[8.5, width-8.5]) {
                for(y=[8.5, height-8.5]) {
                    translate([x, y, 0]) countersunk_hole();
                }
            }
            
            // Scasso ovale esterno per il cavo Type-C
            translate([width/2, 10, -epsilon]) type_c_recess(h=1.5);
            
            // Fori ventilazione a nido d'ape (Più piccoli: r=1.8, e distanti dalla Type-C)
            // Partiamo da row=3 per allontanarli dal basso (dove c'è la porta)
            for (row=[2:8]) {
                for (col=[0:15]) {
                    offset_x = (row % 2 == 0) ? 0 : 2.7;
                    translate([18 + col*5.4 + offset_x, 15 + row*3.12, -epsilon])
                    rotate([0, 0, 30]) 
                    cylinder(r=1.8, h=shell_thickness+2*epsilon, $fn=6);
                }
            }
            
            // Dettagli "NASA/Nerd" e logo
            // Poiché guardiamo il retro dal basso (asse Z negativo), dobbiamo usare mirror([1,0,0]) 
            // affinché la scritta NON risulti specchiata dall'esterno.
            translate([width/2, 12, -epsilon])
            linear_extrude(1.0)
            mirror([1, 0, 0]) // Specchia per essere leggibile guardando il retro
            union() {
                // M.O.M.O centrale in basso
                text("M.O.M.O", size=7, font="Arial:style=Bold", halign="center", valign="center");
                
                // Scritte tecniche (Stile Aerospaziale) in piccolo
                translate([0, -5, 0])
                text("PROTOTYPE MK-IV // FLIGHT READY", size=2, font="Courier New", halign="center", valign="center");
                
                translate([0, 5, 0])
                text("SN: 004-ESP32-S3", size=2, font="Courier New", halign="center", valign="center");
            }
        }
        
        // --- LABBRO INTERNO A SCOMPARSA (TAPPO) ---
        // Questo bordino sporge verso l'alto ed entra DENTRO la main_shell
        translate([wall_thickness + clearance, wall_thickness + clearance, shell_thickness - epsilon])
        difference() {
            rounded_box(width - 2*(wall_thickness + clearance), height - 2*(wall_thickness + clearance), 1.5, max(1, corner_radius - wall_thickness));
            translate([wall_thickness, wall_thickness, -epsilon])
            rounded_box(width - 4*wall_thickness, height - 4*wall_thickness, 2, max(1, corner_radius - 2*wall_thickness));
        }
    }
}
