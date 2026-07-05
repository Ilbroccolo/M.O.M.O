// dummy_electronics.scad
include <../core/globals.scad>

module dummy_display() {
    // Sunton Edge-to-Edge Display
    color("Black") cube([sunton_w, sunton_h, 2]); // Vetro
    color("DarkGreen") translate([2, 2, -2]) cube([sunton_w - 4, sunton_h - 4, 2]); // PCB
}

module dummy_battery() {
    color("Silver") cube([batt_w, batt_h, batt_d]);
}

module dummy_mic() {
    color("DarkGreen") cylinder(r=mic_d/2, h=mic_h);
}

module dummy_amp() {
    color("DarkGreen") cube([amp_w, amp_h, amp_d]);
}

module dummy_speaker() {
    color("DimGray") cube([speaker_w, speaker_h, speaker_d]);
}

module dummy_wheel() {
    color("DimGray") 
    // Wheel diameter 9mm (r=4.5), width 3.5mm
    rotate([0, 90, 0]) cylinder(r=4.5, h=3.5);
}
