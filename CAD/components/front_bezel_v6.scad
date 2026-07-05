// front_bezel_v6.scad
include <../core/globals.scad>
include <../core/utils.scad>

module front_bezel_v6() {
    color("DimGray")
    union() {
        difference() {
            intersection() {
                pebble_box(width, height, depth, corner_radius);
                translate([0, 0, depth - shell_thickness])
                cube([width, height, shell_thickness]);
            }
            
            hull() {
                translate([width/2 - (sunton_w + 0.5)/2, height/2 - (sunton_h + 0.5)/2, depth - shell_thickness - epsilon])
                rounded_box(sunton_w + 0.5, sunton_h + 0.5, epsilon, 4);
                translate([width/2 - (sunton_w - 2)/2, height/2 - (sunton_h - 2)/2, depth + epsilon])
                rounded_box(sunton_w - 2, sunton_h - 2, epsilon, 4);
            }
            
            // Fessura per Pry Notch (Sotto, al centro)
            translate([width/2 - 3, -epsilon, depth - 2]) cube([6, 3, 3]);
        }
        
        // --- LABBRO E DENTINI A SCATTO (Snap-Fit) ---
        // Labbro che entra nella scocca
        translate([wall_thickness + 0.2, wall_thickness + 0.2, depth - shell_thickness - 1])
        difference() {
            rounded_box(width - 2*wall_thickness - 0.4, height - 2*wall_thickness - 0.4, 1, max(1, corner_radius - wall_thickness));
            translate([1, 1, -epsilon])
            rounded_box(width - 2*wall_thickness - 2.4, height - 2*wall_thickness - 2.4, 1 + 2*epsilon, max(1, corner_radius - wall_thickness - 1));
        }
        
        // Dentino Superiore
        translate([width/2, height - wall_thickness, depth - 1.5])
        rotate([0, 90, 0]) cylinder(r=0.6, h=18, center=true, $fn=10);
        
        // Dentino Inferiore
        translate([width/2, wall_thickness, depth - 1.5])
        rotate([0, 90, 0]) cylinder(r=0.6, h=18, center=true, $fn=10);
    }
}
