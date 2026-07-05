// main_v6.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/main_shell_v6.scad>
include <../components/accessories_v5.scad>
include <../components/mid_frame_v5.scad>
include <../components/back_plate_v6.scad>
include <../components/front_bezel_v6.scad>

// "assembly" -> Esploso completo
// "print_layout" -> Tutti i pezzi pronti alla stampa
// "assembled_case" -> Tutto chiuso, prodotto finale finito
render_mode = "assembly"; 

if (render_mode == "assembly") {
    
    // Asse Z: Il Sandwich esploso
    translate([0, 0, -20]) back_plate_v6();
    
    // IL CASE ESTERNO 
    main_shell_v6();
    
    // IL VASSOIO (Usa il V5)
    translate([0, 0, 15]) mid_frame_v5();
    
    // Pannello Bottoni Superiore (Usa il V5)
    translate([15, height + 10, depth/2 - 8]) top_interface_v5();
    
    // Manopola Volume 
    translate([15 + 60, height + 18, depth/2]) 
    rotate([-90, 0, 0]) 
    custom_wheel();
    
    // Cornice Frontale
    translate([0, 0, 50]) front_bezel_v6();
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_shell_v6();
    translate([0, 80, 0]) front_bezel_v6();
    translate([0, 160, 0]) back_plate_v6();
    translate([130, 0, 0]) mid_frame_v5();
    translate([130, 80, 0]) top_interface_v5();
    translate([170, 80, 0]) custom_wheel(); 
} else if (render_mode == "assembled_case") {
    
    main_shell_v6();
    back_plate_v6();
    translate([0, 0, 5]) mid_frame_v5(); 
    front_bezel_v6();
    
    translate([15, height - 4.8, depth/2 - 8]) top_interface_v5();
    
    translate([75, height + 0.1, depth/2])
    rotate([-90, 0, 0])
    custom_wheel();
    
}
