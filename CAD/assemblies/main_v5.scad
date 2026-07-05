// main_v5.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/main_shell_v5.scad>
include <../components/accessories_v5.scad>
include <../components/mid_frame_v5.scad>
include <../components/back_plate.scad>
include <../components/front_bezel.scad>

// "assembly" -> Esploso completo
// "print_layout" -> Tutti i pezzi pronti alla stampa
// "assembled_case" -> Tutto chiuso, prodotto finale finito
render_mode = "assembly"; 

if (render_mode == "assembly") {
    
    // Asse Z: Il Sandwich esploso
    translate([0, 0, -20]) back_plate();
    
    // IL CASE ESTERNO 
    main_shell_v5();
    
    // IL VASSOIO 
    translate([0, 0, 15]) mid_frame_v5();
    
    // Pannello Bottoni Superiore
    translate([15, height + 10, depth/2 - 8]) top_interface_v5();
    
    // Manopola Volume (Orientata verso l'alto, asse Y)
    translate([15 + 60, height + 18, depth/2]) 
    rotate([-90, 0, 0]) 
    custom_wheel();
    
    // Cornice Frontale
    translate([0, 0, 50]) front_bezel();
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_shell_v5();
    translate([0, 80, 0]) front_bezel();
    translate([0, 160, 0]) back_plate();
    translate([130, 0, 0]) mid_frame_v5();
    translate([130, 80, 0]) top_interface_v5();
    translate([170, 80, 0]) custom_wheel(); 
} else if (render_mode == "assembled_case") {
    
    main_shell_v5();
    back_plate();
    translate([0, 0, 5]) mid_frame_v5(); // Il vassoio è spinto a Z=5 per non uscire
    front_bezel();
    
    // Il pannello bottoni incassato
    translate([15, height - 4.8, depth/2 - 8]) top_interface_v5();
    
    // La manopola appoggiata sul bordo superiore
    // X=75 (15+60), Y=height+0.1 (appena sopra), Z=depth/2
    translate([75, height + 0.1, depth/2])
    rotate([-90, 0, 0])
    custom_wheel();
    
}
