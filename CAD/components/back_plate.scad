// back_plate.scad
include <../core/globals.scad>
include <../core/utils.scad>

module back_plate() {
    color("DimGray")
    difference() {
        // Piastra di base
        intersection() {
            pebble_box(width, height, depth, corner_radius);
            cube([width, height, shell_thickness]);
        }
        
        // Svasature per le viti M3
        translate([corner_radius, corner_radius, 0]) countersunk_hole();
        translate([width - corner_radius, corner_radius, 0]) countersunk_hole();
        translate([corner_radius, height - corner_radius, 0]) countersunk_hole();
        translate([width - corner_radius, height - corner_radius, 0]) countersunk_hole();
        
        // Foro Type-C
        translate([width/2, 10, -epsilon]) type_c_hole();
        // Scasso ovale esterno per il cavo
        translate([width/2, 10, -epsilon]) type_c_recess(h=1.5);
        
        // Fori ventilazione esagonali a VERO nido d'ape
        // Distanza orizzontale = R * 3, Distanza verticale = R * sqrt(3)
        // Usiamo R=2.5 per i fori (raggio esterno). Distanza X = 7.5, Distanza Y = 4.33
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
    }
}
