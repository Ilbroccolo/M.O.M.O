// mid_frame_v3.scad
include <../core/globals.scad>
include <../core/utils.scad>

module mid_frame_v3() {
    color("DimGray")
    union() {
        difference() {
            // La scheda principale
            translate([wall_thickness + 1, wall_thickness + 1, 0])
            rounded_box(width - 2*(wall_thickness + 1), height - 2*(wall_thickness + 1), 2.4, max(1, corner_radius - wall_thickness));
            
            // Fori grandi di svuotamento per risparmiare materiale
            translate([30, 30, -epsilon])
            rounded_box(40, 20, 2.4 + 2*epsilon, 5);
            
            translate([80, 20, -epsilon])
            rounded_box(25, 25, 2.4 + 2*epsilon, 5);
            
            // Foro angolare moschettone
            translate([width - 15, height - 15, -epsilon])
            cube([15, 15, 6 + 2*epsilon]);
            
            // --- CABLE ROUTING ---
            // Passaggio cavi per lo schermo (Dal piano frontale al retro)
            translate([15, height/2 + 10, -epsilon])
            rounded_box(10, 20, 2.4 + 2*epsilon, 3); // A asola
            
            // Canali superficiali per i fili (scassi di 1.2mm)
            translate([40, 55, 1.2]) cube([40, 4, 2]); // Orizzontale superiore
            translate([75, 30, 1.2]) cube([4, 25, 2]); // Verticale di raccordo
        }
        
        // --- CLIP FLESSIBILI (SNAP-FITS) PER I COMPONENTI ---
        
        // Clip Batteria (Centro, orientata verticalmente)
        // Larghezza ~34, Lunghezza ~50
        translate([width/2 - 17, height/2 - 25, 2.4])
        union() {
            translate([0, 25, 0]) rotate([0, 0, -90]) snap_hook(length=10, thickness=1.5, depth=8); // Lato sx
            translate([34, 25, 0]) rotate([0, 0, 90]) snap_hook(length=10, thickness=1.5, depth=8); // Lato dx
            // Fermi di posizionamento
            translate([17, 0, 0]) cube([10, 2, 4], center=true); // Fondo
            translate([17, 50, 0]) cube([10, 2, 4], center=true); // Cima
        }
        
        // Clip Speaker / Amp
        translate([width - 35, 15, 2.4])
        union() {
            translate([0, 10, 0]) rotate([0, 0, -90]) snap_hook(length=8, thickness=1.5, depth=5);
            translate([20, 10, 0]) rotate([0, 0, 90]) snap_hook(length=8, thickness=1.5, depth=5);
            translate([10, 0, 0]) cube([8, 2, 3], center=true);
        }
    }
}
