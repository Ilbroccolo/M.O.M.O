// mid_frame.scad
include <../core/globals.scad>
include <../core/utils.scad>

module mid_frame() {
    color("DimGray")
    difference() {
        // La scheda PCB principale che fa da vassoio (Bento Box)
        translate([wall_thickness + 1, wall_thickness + 1, 0])
        cube([width - 2*(wall_thickness + 1), height - 2*(wall_thickness + 1), 2.4]);
        
        // Incastro per Batteria
        translate([width/2, height/2, 1.2])
        cube([batt_w, batt_h, 5], center=true);
        
        // Incastro per Microfono
        translate([20, height/2 - 10, -epsilon])
        cylinder(r=mic_d/2, h=5, $fn=30);
        
        // Incastro per Amplificatore
        translate([width - 25, height - 15, 1.2])
        cube([amp_w, amp_h, 5], center=true);
        
        // Incastro per Speaker
        translate([width - 25 - speaker_w/2, 15 - speaker_h/2, 6 - speaker_d + epsilon])
        cube([speaker_w + press_fit*2, speaker_h + press_fit*2, speaker_d + epsilon]);
        
        // --- SCASSO SUL VASSOIO PER IL FORO ANGOLARE DEL MOSCHETTONE ---
        // Taglio il vassoio centrale per fare spazio al rinforzo angolare
        translate([width - 12, height - 12, -epsilon])
        cube([12, 12, 6 + 2*epsilon]);
        
        // --- SCASSO AD "H" PER AERAZIONE / CABLE ROUTING ---
        // Permette di vedere il pattern a nido d'ape del pannello posteriore
        translate([width/2, height/2, 1.2]) cube([width - 30, 8, 5], center=true); 
        translate([20, height/2, 1.2]) cube([8, 35, 5], center=true); 
        translate([width - 25, height/2, 1.2]) cube([8, 45, 5], center=true);
    }
}
