// accessories_v2.scad
include <../core/globals.scad>
include <../core/utils.scad>

module top_interface_v5() {
    color("Silver")
    union() {
        difference() {
            union() {
                // Piastra base estetica (si incastra nel foro 75x16)
                translate([-15, -(height - 4.8), -(depth/2 - 8)])
                intersection() {
                    pebble_box(width, height, depth, corner_radius);
                    translate([15, height - 4.8, depth/2 - 8]) cube([75, 4.8, 16]);
                }
                
                // Flangia interna per il montaggio (più larga del foro 75x16)
                // Serve per avvitare/incollare il pezzo dall'interno senza che cada fuori
                translate([-3, 0, -4]) 
                rounded_box(75 + 6, 2, 16 + 8, 2);
            }
            
            // --- INCASSO PER LA MANOPOLA (Recess) ---
            // Scaviamo una "pozza" tonda di 3mm di profondità per far sprofondare la ghiera
            // così risulta a basso profilo senza toccare la scocca
            translate([60, 1.8, 8])
            rotate([-90, 0, 0])
            cylinder(r=7.5, h=3.5, $fn=50); 
            
            // Foro passante per l'albero del Rotary Encoder (al centro dell'incasso)
            translate([60, -epsilon, 8])
            rotate([-90, 0, 0])
            cylinder(r=3.5, h=10, $fn=30);  
            
            // Fori per i 3 bottoni principali (Distribuiti in modo simmetrico: 15, 30, 45)
            // Raggio foro 4.5mm
            for (i = [1:3]) {
                translate([i*15, 4.8 + epsilon, 8])
                rotate([90, 0, 0])
                cylinder(r=4.5, h=10, $fn=30);
            }
            
            // --- SCANALATURE PER BINARI A SCIVOLO (Sliding Rails) ---
            // Tagli verticali ai bordi della flangia che scorrono sui binari della scocca
            translate([-3, 0, -epsilon]) cube([1.5, 2.2, 24]); 
            translate([76.5, 0, -epsilon]) cube([1.5, 2.2, 24]); 
        }
        
        // --- DENTI DI ATTRITO (Friction Bumps) ---
        // Minuscoli rialzi dentro le scanalature che incastrano a forza il pannello
        // quando arriva a fine corsa, rendendolo inamovibile
        translate([-2.5, 1.1, 4]) sphere(r=0.4, $fn=10);
        translate([77.5, 1.1, 4]) sphere(r=0.4, $fn=10);
        
        // --- BOTTONI A FLESSIONE (Flexure Buttons) ---
        // I bottoni sono stampati uniti alla piastra da dei "ponti" sottili
        for (i = [1:3]) {
            translate([i*15, 0, 8])
            union() {
                // Tappo del bottone (esterno)
                translate([0, 4.8, 0]) rotate([90, 0, 0]) button_cap();
                
                // Plunger (il cilindro interno che andrà a premere il tact-switch)
                translate([0, 3.8, 0]) rotate([90, 0, 0]) cylinder(r=2, h=4.8, $fn=20);
                
                // Ponti di flessione (Flexure bridges)
                // Sottili (0.8mm) e flessibili, legano il bottone alla scocca
                translate([0, 1.5, 0]) cube([9, 0.8, 3], center=true); // Orizzontale
            }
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
            // Corpo principale: Manopola larga e incassata (Diametro 14mm, Spessore totale 6mm)
            // Di cui 3mm sprofonderanno nell'incasso del case, lasciando sporgere solo 3mm!
            cylinder(r1=7.0, r2=6.5, h=6, $fn=50);
            
            // Knurling (zigrinatura) attorno al bordo, solo sulla parte che sporge (ultimi 3mm)
            for(i=[0:30]) {
                rotate([0, 0, i * (360/30)])
                translate([6.8, 0, 3])
                cylinder(r=0.4, h=3, $fn=15); 
            }
        }
        // Foro D-Shaft CIECO (Blind Hole) - Profondo 4.5mm
        // Il tappo superiore (gli ultimi 1.5mm) è perfettamente liscio e copre il perno metallico
        translate([0,0,-epsilon])
        difference() {
            cylinder(r=3.1, h=4.5, $fn=30); 
            translate([-4, 1.6, 0]) cube([8, 4, 4.5]);
        }
        // Svaso per invitare l'albero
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
