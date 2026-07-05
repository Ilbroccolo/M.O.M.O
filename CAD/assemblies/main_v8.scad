// main_v8.scad
include <../core/globals.scad>
include <../core/utils.scad>
include <../components/main_shell_v8.scad>
include <../components/accessories_v5.scad>
include <../components/mid_frame_v5.scad>
include <../components/back_plate_v6.scad>
include <../components/front_bezel_v6.scad>
include <../components/desk_stand.scad>

// "assembly" -> Esploso completo
// "print_layout" -> Tutti i pezzi pronti alla stampa
// "assembled_case" -> Tutto chiuso, prodotto finale finito
// "desk_view" -> Il dispositivo montato e poggiato sul suo stand da scrivania!
render_mode = "desk_view"; 

if (render_mode == "assembly") {
    
    translate([0, 0, -20]) back_plate_v6();
    main_shell_v8();
    translate([0, 0, 15]) mid_frame_v5();
    translate([15, height + 10, depth/2 - 8]) top_interface_v5();
    translate([15 + 60, height + 18, depth/2]) rotate([-90, 0, 0]) custom_wheel();
    translate([0, 0, 50]) front_bezel_v6();
    
    // Mostriamo lo stand spostato di lato nell'esploso
    translate([0, -80, 0]) desk_stand();
    
} else if (render_mode == "print_layout") {
    translate([0, 0, 0]) main_shell_v8();
    translate([0, 80, 0]) front_bezel_v6();
    translate([0, 160, 0]) back_plate_v6();
    translate([130, 0, 0]) mid_frame_v5();
    translate([130, 80, 0]) top_interface_v5();
    translate([170, 80, 0]) custom_wheel(); 
    // Stand da scrivania
    translate([130, 160, 0]) desk_stand();
    
} else if (render_mode == "assembled_case") {
    main_shell_v8();
    back_plate_v6();
    translate([0, 0, 5]) mid_frame_v5(); 
    front_bezel_v6();
    translate([15, height - 4.8, depth/2 - 8]) top_interface_v5();
    translate([75, height + 0.1, depth/2]) rotate([-90, 0, 0]) custom_wheel();
    
} else if (render_mode == "desk_view") {
    // La Docking Station sul tavolo
    desk_stand();
    
    // Il dispositivo assemblato, sollevato e ruotato per incastrarsi nello stand!
    translate([0, 0, 10])
    rotate([60, 0, 0])
    union() {
        main_shell_v8();
        back_plate_v6();
        translate([0, 0, 5]) mid_frame_v5(); 
        front_bezel_v6();
        translate([15, height - 4.8, depth/2 - 8]) top_interface_v5();
        translate([75, height + 0.1, depth/2]) rotate([-90, 0, 0]) custom_wheel();
    }
}
