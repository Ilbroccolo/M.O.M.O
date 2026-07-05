// desk_stand.scad
include <../core/globals.scad>
include <../core/utils.scad>

module desk_stand() {
    color("Silver")
    difference() {
        // Base massiccia dello stand (Culla)
        // Larga 130mm, profonda 60mm, alta 35mm
        translate([-10, -40, 0])
        rounded_box(width + 20, 60, 35, 10);
        
        // Lo "Stampo" del dispositivo per svuotare la culla
        // Inclinato a 60 gradi verso l'alto (angolo perfetto da scrivania)
        translate([-0.5, 0, 10]) // Rialzato di 10mm dal tavolo
        rotate([60, 0, 0])
        // Usiamo un pebble_box leggermente più largo per creare tolleranza
        pebble_box(width + 1, height + 10, depth + 1, corner_radius);
        
        // --- PASSAGGIO CAVO TYPE-C ---
        // Foro circolare passante verso l'alto
        translate([width/2, 5, -epsilon])
        cylinder(r=7, h=30, $fn=30);
        
        // Scanalatura orizzontale sul retro per far scorrere il cavo sul tavolo
        // (Il cavo esce verso il retro della scrivania)
        translate([width/2 - 4, 5, -epsilon])
        cube([8, 30, 8]);
        
        // Smusso estetico frontale
        translate([-15, -45, 20])
        rotate([-15, 0, 0])
        cube([width + 30, 20, 20]);
    }
}
