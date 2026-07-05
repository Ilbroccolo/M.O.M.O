// back_plate_v6.scad
include <../core/globals.scad>
include <../core/utils.scad>

module back_plate_v6() {
    color("DimGray")
    union() {
        difference() {
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                cube([width, height, shell_thickness]);
            }
            
            // Foro Type-C
            translate([width/2, 10, -epsilon]) type_c_hole();
            translate([width/2, 10, -epsilon]) type_c_recess(h=1.5);
            
            // Fori ventilazione
            for (row=[0:7]) {
                for (col=[0:11]) {
                    offset_x = (row % 2 == 0) ? 0 : 3.75;
                    translate([18 + col*7.5 + offset_x, 15 + row*4.33, -epsilon])
                    rotate([0, 0, 30])
                    cylinder(r=2.5, h=shell_thickness+2*epsilon, $fn=6);
                }
            }
            
            // Scritta
            translate([width/2, 58, -epsilon])
            linear_extrude(1.5)
            text("M.O.M.O V6", size=10, font="Arial:style=Bold", halign="center", valign="center");
            
            // Fessura per Pry Notch (Sotto, al centro)
            translate([width/2 - 3, -epsilon, -epsilon]) cube([6, 3, 2.5]);
        }
        
        // --- LABBRO E DENTINI A SCATTO (Snap-Fit) ---
        translate([wall_thickness + 0.2, wall_thickness + 0.2, shell_thickness])
        difference() {
            rounded_box(width - 2*wall_thickness - 0.4, height - 2*wall_thickness - 0.4, 1, max(1, corner_radius - wall_thickness));
            translate([1, 1, -epsilon])
            rounded_box(width - 2*wall_thickness - 2.4, height - 2*wall_thickness - 2.4, 1 + 2*epsilon, max(1, corner_radius - wall_thickness - 1));
        }
        
        // Dentino Superiore
        translate([width/2, height - wall_thickness, 2.5])
        rotate([0, 90, 0]) cylinder(r=0.6, h=18, center=true, $fn=10);
        
        // Dentino Inferiore (verrà interrotto a metà dal Pry Notch, che va bene!)
        translate([width/2, wall_thickness, 2.5])
        rotate([0, 90, 0]) cylinder(r=0.6, h=18, center=true, $fn=10);
    }
}
