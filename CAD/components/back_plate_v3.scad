// back_plate_v3.scad
include <../core/globals.scad>
include <../core/utils.scad>

module back_plate_v3() {
    color("DimGray")
    difference() {
        // Piastra di base
        intersection() {
            pebble_box(width, height, depth, corner_radius);
            cube([width, height, shell_thickness]);
        }
        
        // Svasature per le viti M3
        for(x=[8.5, width-8.5]) {
            for(y=[8.5, height-8.5]) {
                translate([x, y, 0]) countersunk_hole();
            }
        }
        
        // Scasso ovale esterno per il cavo Type-C
        translate([width/2, 10, -epsilon]) type_c_recess(h=1.5);
        
        // Fori ventilazione esagonali a VERO nido d'ape
        for (row=[0:7]) {
            for (col=[0:11]) {
                offset_x = (row % 2 == 0) ? 0 : 3.75;
                translate([18 + col*7.5 + offset_x, 15 + row*4.33, -epsilon])
                rotate([0, 0, 30]) // Ruotiamo di 30 gradi così i lati piatti si affacciano
                cylinder(r=2.5, h=shell_thickness+2*epsilon, $fn=6);
            }
        }
        
        // Scritta M.O.M.O (Incisa sul retro)
        translate([width/2, 58, -epsilon])
        linear_extrude(1.5)
        text("M.O.M.O", size=10, font="Arial:style=Bold", halign="center", valign="center");
        
        // --- GROOVE (Scanalatura) per il Lip inferiore della main_shell ---
        translate([wall_thickness/2, wall_thickness/2, shell_thickness - 1.5])
        difference() {
            rounded_box(width - wall_thickness, height - wall_thickness, 1.5 + epsilon, max(1, corner_radius - wall_thickness/2));
            translate([wall_thickness/2, wall_thickness/2, -epsilon])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 1.5 + 3*epsilon, max(1, corner_radius - wall_thickness));
        }
    }
}
