// assembly.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/main_shell.scad>
include <../components/accessories.scad>
include <../components/mid_frame.scad>
include <../components/back_plate.scad>
include <../components/front_bezel.scad>

// "assembly" -> Esploso completo
// "print_layout" -> Tutti i pezzi pronti alla stampa
// "bento_box" -> Vassoio assemblato
// "empty_bento" -> Vassoio vuoto
// "assembled_case" -> Tutto chiuso, prodotto finale finito
render_mode = "assembled_case"; 

if (render_mode == "assembly") {
    
    // Asse Z: Il Sandwich esploso
    translate([0, 0, -20]) back_plate();
    
    // IL CASE ESTERNO 
    main_body();
    
    // IL VASSOIO 
    translate([0, 0, 15]) mid_frame();
    
    // Pannello Bottoni Superiore
    translate([15, height + 10, depth/2 - 8]) top_interface();
    
    // La nostra Rotellina Custom (Galleggia di fianco all'asola del pannello)
    translate([15 + 55, height + 15, depth/2]) rotate([-90, 0, 0]) custom_wheel();
    // Rotellina esplosa
    translate([15 + 60 - 3, height + 10, depth/2]) 
    rotate([0, 90, 0]) 
    custom_wheel();
    
    // Cornice Frontale
    translate([0, 0, 50]) front_bezel();
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_body();
    translate([0, 70, 0]) front_bezel();
    translate([0, 140, 0]) back_plate();
    translate([120, 0, 0]) mid_frame();
    translate([120, 70, 0]) top_interface();
    translate([160, 70, 0]) custom_wheel(); // Aggiunta al piatto di stampa!
    translate([160, 70, 0]) custom_wheel();
} else if (render_mode == "assembled_case") {
    
    main_body();
    back_plate();
    translate([0, 0, 5]) mid_frame();
    front_bezel();
    
    // Il pannello bottoni incassato
    translate([15, height - 4.8, depth/2 - 8]) top_interface();
    
    // La ruota esattamente al centro dell'asola (X=15+60=75. Centro=3, offset=72)
    translate([72, height - 2.4, depth/2])
    rotate([0, 90, 0])
    custom_wheel();
    
}
