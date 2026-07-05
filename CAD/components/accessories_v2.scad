// accessories_v2.scad
include <../core/globals.scad>
include <../core/utils.scad>

module top_interface() {
    color("Silver")
    union() {
        difference() {
            // Piastra base
            translate([-15, -(height - 4.8), -(depth/2 - 8)])
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                translate([15, height - 4.8, depth/2 - 8]) cube([75, 4.8, 16]);
            }
            
            // Asola per la Rotellina (X=60, Rimpicciolita per la nuova rotellina)
            translate([60, 2.4, 8])
            cube([6, 13, 14], center=true); 
            
            // Fori per i 3 bottoni principali (Distribuiti in modo simmetrico: 15, 30, 45)
            for (i = [1:3]) {
                translate([i*15, -epsilon, 8])
                rotate([-90, 0, 0])
                cylinder(r=4.5, h=4.8 + 2*epsilon, $fn=30);
            }
        }
        
        // Bottoni (Perfettamente a filo col pannello)
        for (i = [1:3]) {
            translate([i*15, 4.8, 8])
            rotate([-90, 0, 0])
            button_cap();
        }
    }
}

module button_cap() {
    color("DimGray")
    union() {
        cylinder(r=4, h=1.0, $fn=30); 
        translate([0, 0, 1.0]) cylinder(r1=4, r2=3.5, h=0.5, $fn=30); 
    }
}

module custom_wheel() {
    color("DarkOrange")
    difference() {
        union() {
            // Corpo principale rimpicciolito (Diametro 12mm, Spessore 5mm)
            cylinder(r=6.0, h=5, $fn=50);
            for(i=[0:24]) {
                rotate([0, 0, i * (360/24)])
                translate([6.0, 0, 0])
                cylinder(r=0.4, h=5, $fn=15); // Knurling rimpicciolito
            }
        }
        // Foro D-Shaft invariato (Standard 6mm)
        translate([0,0,-epsilon])
        difference() {
            cylinder(r=3.1, h=5 + 2*epsilon, $fn=30); 
            translate([-4, 1.6, 0]) cube([8, 4, 5 + 2*epsilon]);
        }
        translate([0,0,-epsilon])
        cylinder(r1=3.5, r2=3.1, h=0.5, $fn=30);
    }
}

module dummy_wheel() {
    custom_wheel(); // Alias per compatibilità
}

module top_orange_loop() {
    color("DarkOrange")
    difference() {
        hull() {
            cylinder(r=6, h=4.8, $fn=30);
            translate([15, 0, 0]) cylinder(r=6, h=4.8, $fn=30);
        }
        translate([7.5, 0, -epsilon])
        hull() {
            cylinder(r=3, h=4.8 + 2*epsilon, $fn=30);
            translate([0, 10, 0]) cylinder(r=3, h=4.8 + 2*epsilon, $fn=30);
        }
    }
}

module back_clips() {
    color("DimGray")
    union() {
        translate([20, 0, 0]) cube([10, 15, 6]);
        translate([width - 30, 0, 0]) cube([10, 15, 6]);
    }
}
