// main_v4.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/accessories_v2.scad> // I bottoni e la ghiera restano invariati
include <../components/main_shell_v4.scad>
include <../components/front_bezel_v4.scad>
include <../components/back_plate_v4.scad>

// "exploded_assembly" -> Vista a sandwich, pezzi staccati in Z, nessuna compenetrazione
// "print_layout" -> Pezzi stesi sul piatto per la stampa 3D
// "assembled_case" -> Tutto chiuso, prodotto finale
// "inspect_bento" -> Capovolge la scocca per mostrare il vassoio e i compartimenti interni
render_mode = "exploded_assembly"; 

module full_assembly() {
    main_shell_v4();
    back_plate_v4();
    front_bezel_v4();
    
    // Pannello e ruota
    translate([15, height - 4.8, depth/2 - 8]) top_interface();
    translate([72, height - 2.4, depth/2]) rotate([0, 90, 0]) custom_wheel();
}

if (render_mode == "exploded_assembly") {
    // Il Sandwich esploso per vedere bene il design interno
    translate([0, 0, -30]) back_plate_v4();
    main_shell_v4();
    translate([0, 0, 30]) front_bezel_v4();
    
    // Elementi esterni esplosi lateralmente e in alto
    translate([15, height + 10, depth/2 - 8]) top_interface();
    translate([15 + 60 - 3, height + 10, depth/2]) rotate([0, 90, 0]) custom_wheel();
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_shell_v4();
    // Ruotiamo il bezel per stamparlo piatto
    translate([0, 80, shell_thickness]) rotate([180, 0, 0]) front_bezel_v4();
    translate([0, 160, 0]) back_plate_v4();
    
    translate([130, 80, 0]) top_interface();
    translate([170, 80, 0]) custom_wheel();
    
} else if (render_mode == "inspect_bento") {
    // Ruota la scocca di 180 gradi per mostrare il vassoio dal basso
    translate([0, height, 32]) rotate([180, 0, 0]) main_shell_v4();
    
} else if (render_mode == "assembled_case") {
    full_assembly();
}
