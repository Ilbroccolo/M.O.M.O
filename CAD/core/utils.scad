// utils.scad
include <globals.scad>

module pebble_box(w, h, d, r) {
    safe_r = min(r, w/2.01, h/2.01, d/2.01);
    translate([safe_r, safe_r, safe_r])
    minkowski() {
        cube([w - 2*safe_r, h - 2*safe_r, d - 2*safe_r]);
        sphere(r=safe_r);
    }
}

module rounded_box(w, h, d, r) {
    safe_r = min(r, w/2.01, h/2.01);
    linear_extrude(height=d)
    translate([safe_r, safe_r])
    minkowski() {
        square([w - 2*safe_r, h - 2*safe_r]);
        circle(r=safe_r);
    }
}

module screw_boss(h=10, outer_r=3.5, inner_r=1.3) {
    difference() {
        cylinder(r=outer_r, h=h, $fn=30);
        translate([0, 0, -epsilon])
        cylinder(r=inner_r, h=h + 2*epsilon, $fn=30);
    }
}

module countersunk_hole(h=4, screw_r=1.6, head_r=3.0, head_h=1.8) {
    translate([0,0,-epsilon]) cylinder(r=screw_r, h=h+2*epsilon, $fn=30);
    translate([0, 0, -epsilon]) cylinder(r1=head_r, r2=screw_r, h=head_h + epsilon, $fn=30);
}

module snap_hook(length=10, thickness=1.5, depth=4) {
    linear_extrude(height=length)
    polygon(points=[[0,0], [thickness,0], [thickness, depth-1], [thickness+1, depth-0.5], [thickness, depth], [0, depth]]);
}

module snap_bump(r=1) {
    sphere(r=r, $fn=20);
}

// Forma ovale perfetta per un cavo Type-C
module type_c_hole() {
    hull() {
        translate([-2.9, 0, 0]) cylinder(r=1.6, h=10, $fn=30, center=true);
        translate([ 2.9, 0, 0]) cylinder(r=1.6, h=10, $fn=30, center=true);
    }
}

// Scasso ovale esterno per accogliere la plastica del cavo Type-C (Reso più piccolo ed elegante)
module type_c_recess(h=2) {
    hull() {
        translate([-3.5, 0, 0]) cylinder(r=2.5, h=h, $fn=30, center=true);
        translate([ 3.5, 0, 0]) cylinder(r=2.5, h=h, $fn=30, center=true);
    }
}
