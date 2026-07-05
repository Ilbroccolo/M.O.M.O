// mid_frame_v5.scad
include <../core/globals.scad>
include <../core/utils.scad>

module bento_compartment(cw, ch, label) {
    // Muri perimetrali (Saliti dal vassoio)
    difference() {
        cube([cw + 4, ch + 4, 4]); // Muro spesso 2mm
        translate([2, 2, -epsilon]) cube([cw, ch, 4 + 2*epsilon]); // Cella interna
    }
    
    // Griglia colla (Rilievi di 0.5mm sul fondo)
    for(x=[4 : 3 : cw-4]) {
        for(y=[4 : 3 : ch-4]) {
            translate([x+2, y+2, 0]) cube([1.5, 1.5, 0.5]);
        }
    }
    
    // Testo identificativo (Esterno e leggibile, spessore 0.6mm)
    translate([cw/2 + 2, ch/2 + 2, 0])
    linear_extrude(0.6)
    text(label, size=min(cw, ch)/4, font="Arial:style=Bold", halign="center", valign="center");
}

module bento_circle_compartment(r, label) {
    difference() {
        cylinder(r=r + 2, h=4, $fn=30);
        translate([0, 0, -epsilon]) cylinder(r=r, h=4 + 2*epsilon, $fn=30);
    }
    
    for(x=[-r+2 : 3 : r-2]) {
        for(y=[-r+2 : 3 : r-2]) {
            if (x*x + y*y < (r-2)*(r-2)) {
                translate([x, y, 0]) cube([1.5, 1.5, 0.5]);
            }
        }
    }
    translate([0, 0, 0])
    linear_extrude(0.6)
    text(label, size=r/1.5, font="Arial:style=Bold", halign="center", valign="center");
}

module mid_frame_v5() {
    color("DimGray")
    union() {
        difference() {
            // La scheda PCB principale che fa da vassoio
            translate([wall_thickness + 1, wall_thickness + 1, 0])
            rounded_box(width - 2*(wall_thickness + 1), height - 2*(wall_thickness + 1), 2.4, max(1, corner_radius - wall_thickness));
            
            // --- SCASSO SUL VASSOIO PER IL FORO ANGOLARE DEL MOSCHETTONE ---
            translate([width - 15, height - 15, -epsilon])
            cube([15, 15, 6 + 2*epsilon]);
            
            // Asole per far passare i cavi fronte-retro
            translate([20, height/2 + 10, -epsilon])
            rounded_box(10, 20, 5, 3); 
            
            // --- SCASSO PER IL PANNELLO BOTTONI (TOP INTERFACE) ---
            // Taglio il vassoio sul lato superiore per permettere l'inserimento
            // del pannello a flessione e dei cavi elettronici
            translate([12, height - 8, -epsilon])
            cube([81, 10, 6 + 2*epsilon]);
        }
        
        // --- COMPARTIMENTI BENTO BOX ---
        // Costruiamo le vaschette SOPRA il vassoio (Z=2.4)
        
        // Batteria (Centro, spostata a sinistra)
        translate([30, height/2 - batt_h/2, 2.4])
        bento_compartment(batt_w, batt_h, "BATT");
        
        // Speaker (In basso a destra)
        translate([width - 30, 15, 2.4])
        bento_compartment(speaker_w, speaker_h, "SPK");
        
        // Amplificatore (Sopra lo speaker)
        translate([width - 30, 35, 2.4])
        bento_compartment(amp_w, amp_h, "AMP");
        
        // Microfono (Vicino ai fori in alto a destra)
        translate([100, height - 20, 2.4])
        bento_circle_compartment(mic_d/2 + 1, "MIC");
    }
}
