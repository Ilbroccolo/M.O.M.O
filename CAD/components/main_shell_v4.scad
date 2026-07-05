// main_shell_v4.scad
include <../core/globals.scad>
include <../core/utils.scad>

// Modulo per creare la vaschetta con testo e righe per la colla
module bento_compartment(cw, ch, label) {
    // Muri perimetrali che scendono dal soffitto
    difference() {
        translate([0, 0, -4]) cube([cw + 4, ch + 4, 4]);
        translate([2, 2, -4.1]) cube([cw, ch, 4.2]);
    }
    
    // Soffitto righettato per la colla (Z=0, che in realtà sarà Z=17.6)
    // Creiamo una griglia di micro-cilindri sottratti o aggiunti
    for(x=[4 : 3 : cw-4]) {
        for(y=[4 : 3 : ch-4]) {
            translate([x+2, y+2, -0.5]) cube([1.5, 1.5, 0.5]);
        }
    }
    
    // Testo identificativo (estruso in basso di 0.6mm)
    // Non usiamo mirror, così in inspect_bento si legge dritto
    translate([cw/2 + 2, ch/2 + 2, -0.6])
    linear_extrude(0.6)
    text(label, size=min(cw, ch)/4, font="Arial:style=Bold", halign="center", valign="center");
}

module bento_circle_compartment(r, label) {
    // Muri perimetrali circolari
    difference() {
        translate([0, 0, -4]) cylinder(r=r + 2, h=4, $fn=30);
        translate([0, 0, -4.1]) cylinder(r=r, h=4.2, $fn=30);
    }
    // Griglia colla
    for(x=[-r+2 : 3 : r-2]) {
        for(y=[-r+2 : 3 : r-2]) {
            if (x*x + y*y < (r-2)*(r-2)) {
                translate([x, y, -0.5]) cube([1.5, 1.5, 0.5]);
            }
        }
    }
    translate([0, 0, -0.6])
    linear_extrude(0.6)
    text(label, size=r/1.5, font="Arial:style=Bold", halign="center", valign="center");
}

module main_shell_v4() {
    color("DimGray")
    union() {
        difference() {
            // Corpo principale 
            pebble_box(width, height, depth, corner_radius);
            
            // --- SVUOTAMENTI ---
            // Svuotamento zona elettronica (sotto il mid-frame, Z=2.4 a Z=17.6)
            // Fermandoci a 17.6, lasciamo un vassoio (mid-frame) spesso 2.4mm tra Z=17.6 e Z=20
            translate([wall_thickness, wall_thickness, shell_thickness])
            rounded_box(width - 2*wall_thickness, height - 2*wall_thickness, 20 - 2.4 - shell_thickness, max(1, corner_radius - wall_thickness));
            
            // Svuotamento zona display (Z=20 a Z=32)
            // Questo crea il vano in cui appoggia il PCB del display sopra il vassoio.
            translate([width/2 - (sunton_w + 1)/2, height/2 - (sunton_h + 1)/2, 20])
            rounded_box(sunton_w + 1, sunton_h + 1, depth - 20 + epsilon, 3);
            
            // Taglio fondo (Per far posto al back_plate)
            translate([-epsilon, -epsilon, -epsilon])
            cube([width + 2*epsilon, height + 2*epsilon, shell_thickness + epsilon]);
            
            // Taglio frontale (Per far posto al front_bezel_v4)
            translate([-epsilon, -epsilon, depth - shell_thickness])
            cube([width + 2*epsilon, height + 2*epsilon, shell_thickness + epsilon]);
            
            // --- FORI E SCASSI NEL VASSOIO ---
            // Scasso per il pannello bottoni superiore
            translate([15, height - 4.8 + epsilon, depth/2 - 8])
            cube([75, 5, 16]);
            
            // Fori microfono (Sul bordo superiore, Z=15, X=100)
            translate([100, height - wall_thickness - epsilon, 15])
            rotate([-90, 0, 0]) cylinder(r=1, h=wall_thickness + 2*epsilon, $fn=15);
            
            translate([105, height - wall_thickness - epsilon, 15])
            rotate([-90, 0, 0]) cylinder(r=1, h=wall_thickness + 2*epsilon, $fn=15);
            
            // Foro Moschettone
            translate([width - 8, height - 8, -1])
            cylinder(r=3, h=depth + 2, $fn=30);
            
            // --- MID-FRAME INTEGRATO (Alleggerimenti e cavi) ---
            // Asole passacavi dal display al fondo (attraversano lo strato solido)
            translate([20, height/2 + 10, 15])
            rounded_box(10, 20, 10, 3); // Cavo display
        }
        
        // --- STRUTTURE INTERNE (Pilastri) ---
        // Pilastri angolari per le viti (Si avvitano dal back_plate)
        // Spostati a ridosso della parete (x=5.5, y=5.5) per fondersi con il muro e non fluttuare
        for(x=[5.5, width-5.5]) {
            for(y=[5.5, height-5.5]) {
                translate([x, y, shell_thickness]) 
                screw_boss(h=15.2); // Alti fino a toccare il vassoio a Z=17.6
            }
        }
        
        // Rinforzo Moschettone
        translate([width - 8, height - 8, shell_thickness])
        difference() {
            cylinder(r=6, h=20 - shell_thickness, $fn=30);
            translate([0,0,-1]) cylinder(r=3, h=30, $fn=30);
        }
        
        // --- COMPARTIMENTI ELETTRONICI "BENTO BOX" ---
        // Questi muri scendono dal vassoio (Z=17.6) verso il basso, creando le celle.
        // Hanno il fondo righettato per aggrappare la colla e la sigla incisa.
        
        // Batteria (Centro-sinistra)
        translate([25, height/2 - batt_h/2 - 2, 17.6])
        bento_compartment(batt_w, batt_h, "BATT");
        
        // Speaker (In basso a destra)
        translate([width - 30, 15, 17.6])
        bento_compartment(speaker_w, speaker_h, "SPK");
        
        // Amplificatore (Sopra lo speaker)
        translate([width - 30, 35, 17.6])
        bento_compartment(amp_w, amp_h, "AMP");
        
        // Microfono (Vicino ai fori sul bordo superiore X=100..105, Y=76)
        translate([102.5, height - 12, 17.6])
        bento_circle_compartment(mic_d/2 + 1, "MIC");
    }
}
