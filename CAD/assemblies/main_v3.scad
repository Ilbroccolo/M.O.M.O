// main_v3.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/accessories_v2.scad> // I bottoni e la ghiera restano invariati
include <../components/main_shell_v3.scad>
include <../components/front_bezel_v3.scad>
include <../components/back_plate_v3.scad>
include <../components/mid_frame_v3.scad>

// "assembly" -> Esploso completo in Z (pezzi molto distanti)
// "exploded_close" -> Pezzi leggermente staccati (4mm) per ispezionare gli incastri Lip & Groove
// "print_layout" -> Pezzi stesi sul piatto
// "assembled_case" -> Tutto chiuso, prodotto finale
// "cross_section" -> Taglio a metà per vedere incastri Lip & Groove e i componenti interni
render_mode = "exploded_close"; 

module full_assembly() {
    main_body_v3();
    back_plate_v3();
    translate([0, 0, 15]) mid_frame_v3(); // Allineato al supporto a Z=15
    front_bezel_v3();
    
    // Pannello e ruota
    translate([15, height - 4.8, depth/2 - 8]) top_interface();
    translate([72, height - 2.4, depth/2]) rotate([0, 90, 0]) custom_wheel();
}

if (render_mode == "assembly") {
    translate([0, 0, -30]) back_plate_v3();
    main_body_v3();
    translate([0, 0, 30]) mid_frame_v3();
    translate([0, 0, 50]) front_bezel_v3();
    
    translate([15, height + 10, depth/2 - 8]) top_interface();
    translate([15 + 60 - 3, height + 10, depth/2]) rotate([0, 90, 0]) custom_wheel();
    
} else if (render_mode == "exploded_close") {
    // Spazio di 5mm tra le varie metà per vedere l'incastro
    translate([0, 0, -5]) back_plate_v3();
    main_body_v3();
    translate([0, 0, 15 + 10]) mid_frame_v3(); // Vassoio spostato in alto di 10mm rispetto alla sua sede
    translate([0, 0, 5]) front_bezel_v3(); // Il front_bezel si stacca verso l'alto di 5mm
    
    translate([15, height, depth/2 - 8]) top_interface(); // Tasti staccati di pochi mm
    translate([72, height, depth/2]) rotate([0, 90, 0]) custom_wheel(); // Rotellina staccata
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_body_v3();
    translate([0, 80, 0]) front_bezel_v3();
    translate([0, 160, 0]) back_plate_v3();
    translate([130, 0, 0]) mid_frame_v3();
    translate([130, 80, 0]) top_interface();
    translate([170, 80, 0]) custom_wheel();
    
} else if (render_mode == "assembled_case") {
    full_assembly();
} else if (render_mode == "cross_section") {
    difference() {
        full_assembly();
        
        // Taglio a metà l'intero assieme per mostrare l'interno
        translate([-50, height/2, -50])
        cube([300, 200, 200]);
    }
}
