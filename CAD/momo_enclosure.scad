// M.O.M.O. Deskbuddy Enclosure v3
// "Apple Style" Pebble Edition
// 3D Smooth Curves & Physics-Accurate Buttons
// All units in mm

$fn = 40; // Reduced slightly to avoid extreme render times with 3D minkowski

// --- GLOBAL PARAMETERS ---
width = 110;
height = 60;
depth = 32;
corner_radius = 8; // Curve estreme 3D
wall_thickness = 2.4; 
clearance = 0.25; 

// Display (2.4" ST7789)
disp_w = 42.72;
disp_h = 60.26;
disp_depth = 3.5;

// Mode selection
render_mode = "assembly";

// --- TRUE 3D PEBBLE UTILS (Apple Style) ---
module pebble_box(w, h, d, r) {
    // Usa Minkowski con una SFERA 3D per smussare non solo gli angoli, ma anche la faccia frontale e posteriore (Effetto Saponetta)
    translate([r, r, r])
    minkowski() {
        cube([w - 2*r, h - 2*r, d - 2*r]);
        sphere(r=r);
    }
}

// --- SNAP-FIT UTILS ---
module snap_hook(length=10, thickness=1.5, depth=4) {
    translate([0,0,0])
    linear_extrude(height=length)
    polygon(points=[[0,0], [thickness,0], [thickness, depth-1], [thickness+1, depth-0.5], [thickness, depth], [0, depth]]);
}

// --- MODULES ---

module main_body() {
    difference() {
        // Outer shell (Apple Pebble Shape)
        pebble_box(width, height, depth - wall_thickness*2, corner_radius);
        
        // Inner cavity (Sempre arrotondata)
        translate([wall_thickness, wall_thickness, -1])
        pebble_box(width - wall_thickness*2, height - wall_thickness*2, depth + 2, max(0.1, corner_radius - wall_thickness));
        
        // Front inner lip (per far incastrare il front bezel)
        translate([wall_thickness/2, wall_thickness/2, depth - wall_thickness*2 - 2])
        pebble_box(width - wall_thickness, height - wall_thickness, 3, max(0.1, corner_radius - wall_thickness/2));
        
        // Back inner lip (per far incastrare il back plate)
        translate([wall_thickness/2, wall_thickness/2, -1])
        pebble_box(width - wall_thickness, height - wall_thickness, 2.5, max(0.1, corner_radius - wall_thickness/2));
        
        // Top cutout for interface module (Smussato in 3D con hull)
        translate([15, height - wall_thickness - 1, depth/2 - 10])
        cube([width - 15, wall_thickness + 5, 10]);
        
        // Fessure per Snap-Hooks del Back Plate
        translate([30, wall_thickness/2 - 1, 2]) cube([15, 2, 2]);
        translate([width - 45, wall_thickness/2 - 1, 2]) cube([15, 2, 2]);
        translate([30, height - wall_thickness/2 - 1, 2]) cube([15, 2, 2]);
        translate([width - 45, height - wall_thickness/2 - 1, 2]) cube([15, 2, 2]);
    }
    
    // Supporti per appoggiare il mid-frame a profondità esatta
    translate([wall_thickness, wall_thickness, 10])
    difference() {
        pebble_box(width - wall_thickness*2, height - wall_thickness*2, 2, max(0.1, corner_radius - wall_thickness));
        translate([2, 2, -1])
        pebble_box(width - wall_thickness*2 - 4, height - wall_thickness*2 - 4, 4, max(0.1, corner_radius - wall_thickness));
    }
}

module mid_frame() {
    difference() {
        // Piastra centrale (questa può essere piana)
        translate([corner_radius, corner_radius, 0])
        minkowski() {
            cube([width - wall_thickness*2 - clearance*2 - 2*corner_radius, height - wall_thickness*2 - clearance*2 - 2*corner_radius, 2]);
            cylinder(r=corner_radius - wall_thickness, h=0.01);
        }
        
        // Foro display
        translate([15, 10, -1])
        cube([width - 30 - wall_thickness*2, height - 20 - wall_thickness*2, 4]);
    }
    
    // Pin di centraggio (Friction Fit) per la scheda ESP32
    for(x = [20, 20 + 44]) {
        for(y = [15, 15 + 34]) {
            translate([x, y, 2])
            cylinder(r=1.3, h=3); 
        }
    }
    
    // Binario display
    translate([width/2 - disp_w/2 - 1, height/2 - disp_h/2 - 1, -2])
    difference() {
        cube([disp_w + 2, disp_h + 2, 2]);
        translate([1, 1, -1]) cube([disp_w, disp_h, 4]);
    }
}

module front_bezel() {
    difference() {
        // Bezel plate
        pebble_box(width, height, wall_thickness, corner_radius);
        
        // Foro per il vetro curvo (Edge-to-Edge)
        translate([wall_thickness/2, wall_thickness/2, -1])
        pebble_box(width - wall_thickness, height - wall_thickness, wall_thickness + 2, corner_radius*0.8);
    }
    
    // Labbro posteriore per incastrarsi nel main_body (Snap/Friction Fit)
    translate([wall_thickness/2 + clearance, wall_thickness/2 + clearance, wall_thickness - 0.1])
    difference() {
        // Usiamo 2D per il labbro interno per evitare calcoli lenti
        translate([corner_radius*0.8, corner_radius*0.8, 0])
        minkowski() {
            cube([width - wall_thickness - clearance*2 - 2*corner_radius*0.8, height - wall_thickness - clearance*2 - 2*corner_radius*0.8, 1.8]);
            cylinder(r=corner_radius*0.8, h=0.01);
        }
        translate([wall_thickness, wall_thickness, -1])
        cube([width - wall_thickness*3, height - wall_thickness*3, 4]);
    }
}

module back_plate() {
    difference() {
        // Base plate (Pebble Apple Style)
        pebble_box(width, height, wall_thickness, corner_radius);
        
        // Speaker / Ventilation Grid
        for(i = [0:13]) {
            for(j = [0:3]) {
                translate([20 + i*5, 25 + j*5, -1])
                cylinder(r=1.5, h=wall_thickness + 2);
            }
        }
        
        // USB-C Cutout (bottom center)
        translate([width/2 - 6, 2, -1])
        cube([12, 5, wall_thickness + 2]);
        
        // Tagli ganci
        translate([25, height - 8, -1]) cube([15, 2.5, wall_thickness + 2]);
        translate([width - 40, height - 8, -1]) cube([15, 2.5, wall_thickness + 2]);
    }
    
    // Snap-Hooks
    translate([30, wall_thickness/2 + 1.5, wall_thickness - 0.1]) rotate([0, 0, 90]) snap_hook(length=15, thickness=1.5, depth=3);
    translate([width - 30, wall_thickness/2 + 1.5, wall_thickness - 0.1]) rotate([0, 0, 90]) snap_hook(length=15, thickness=1.5, depth=3);
    translate([45, height - wall_thickness/2 - 1.5, wall_thickness - 0.1]) rotate([0, 0, -90]) snap_hook(length=15, thickness=1.5, depth=3);
    translate([width - 15, height - wall_thickness/2 - 1.5, wall_thickness - 0.1]) rotate([0, 0, -90]) snap_hook(length=15, thickness=1.5, depth=3);
}

module top_interface() {
    color("Silver")
    difference() {
        // Piastra piana (estrusa in 2D per i tasti)
        translate([2, 2, 0])
        minkowski() {
            cube([width - 30 - 4, wall_thickness - 4, 10 - clearance*2]);
            cylinder(r=2, h=0.01);
        }
        
        // 3 pill-shaped buttons holes
        for(i = [0:2]) {
            translate([15 + i*16, -1, 5])
            rotate([-90,0,0])
            cylinder(r=2.25, h=wall_thickness + 2);
        }
        
        // Scroll wheel slot
        translate([65, -1, 5])
        cube([8, wall_thickness + 2, 9], center=true);
        
        // Taglio per il modulo arancione a destra
        translate([width - 45, -1, -1])
        cube([15, wall_thickness + 2, 12]);
    }
}

module physical_buttons() {
    // 3 bottoni stampabili con flangia E GAMBO per toccare la PCB
    color("DarkSlateGray")
    for(i = [0:2]) {
        translate([15 + i*16, 1.5, 5])
        rotate([-90,0,0])
        union() {
            // Corpo del bottone (Pebble)
            translate([0,0,1.5]) sphere(r=2);
            cylinder(r=2, h=1.5);
            
            // Flangia larga alla base che impedisce al bottone di uscire fuori
            translate([0, 0, -1])
            cylinder(r=3.5, h=1);
            
            // Gambo (Stem) che scende verso la scheda madre
            // La scheda è a Z=15, i bottoni a Z=30 (distanza 15mm)
            translate([0, 0, -15])
            cylinder(r=1.2, h=14);
        }
    }
}

module top_orange_loop() {
    color("DarkOrange")
    difference() {
        translate([2,2,2])
        minkowski() {
            cube([10, wall_thickness - 3, 6]);
            sphere(r=2);
        }
        translate([3, -1, 2])
        cube([8, wall_thickness + 3, 6]);
    }
}

module back_clips() {
    color("DarkOrange")
    for(dx = [25, width - 40]) {
        translate([dx, height - 8, 0])
        difference() {
            union() {
                cube([15, 2.5, 6]); 
                translate([0, -25, 6]) cube([15, 25, 2.5]); 
                translate([0, 0, 6]) cube([15, 2.5, 2.5]); 
                translate([0, -2, 2]) cube([15, 3, 1]);
            }
        }
    }
}

// --- DUMMY ELECTRONICS ---
module dummy_display() {
    color("Black") cube([disp_w, disp_h, disp_depth]);
    color("DarkSlateBlue") translate([(disp_w - 36.72)/2, (disp_h - 48.96)/2, disp_depth]) cube([36.72, 48.96, 0.1]);
}

module dummy_pcb() {
    color("DarkGreen") difference() {
        cube([50, 40, 1.6]);
        translate([3, 3, -1]) cylinder(r=1.5, h=4);
        translate([47, 3, -1]) cylinder(r=1.5, h=4);
        translate([3, 37, -1]) cylinder(r=1.5, h=4);
        translate([47, 37, -1]) cylinder(r=1.5, h=4);
    }
    color("Silver") translate([10, 10, 1.6]) cube([18, 25, 3]);
}

module dummy_speaker() {
    color("Black") cube([15, 15, 4]);
    color("Silver") translate([7.5, 7.5, 4]) cylinder(r=6, h=1);
}

module dummy_wheel() {
    color("DimGray") translate([65, 1.5, 5]) rotate([90, 0, 0]) cylinder(r=4.5, h=3.5);
}

// --- RENDER ---

if (render_mode == "assembly") {
    // Front Bezel
    color("Black") translate([0, 0, 0]) front_bezel();
    
    // Dummy Display
    translate([width/2 - disp_w/2, height/2 - disp_h/2, 5]) dummy_display();
    
    // Mid Frame
    color("LightGray") translate([wall_thickness, wall_thickness, 12]) mid_frame();
    
    // Dummy PCB & Speaker
    translate([width/2 - 25, height/2 - 20, 15]) dummy_pcb();
    translate([width - 30, height/2 - 7.5, 15]) dummy_speaker();
    
    // Main Body
    color("DimGray") translate([0, 0, 30]) main_body();
    
    // Back Plate
    color("DarkGray") translate([0, 0, 65]) back_plate();
    
    // Top Interface & Buttons
    translate([15, height - wall_thickness + 5, 30 + depth/2 - 10]) top_interface();
    translate([15, height - wall_thickness + 5, 30 + depth/2 - 10]) physical_buttons();
    translate([15, height - wall_thickness + 5, 30 + depth/2 - 10]) dummy_wheel();
    translate([width - 15 - 14, height - wall_thickness + 5, 30 + depth/2 - 10]) top_orange_loop();
    
    // Back Clips
    translate([0, 0, 65 + wall_thickness]) back_clips();
    
} else if (render_mode == "main_body") { main_body();
} else if (render_mode == "mid_frame") { mid_frame();
} else if (render_mode == "front_bezel") { front_bezel();
} else if (render_mode == "back_plate") { back_plate();
} else if (render_mode == "top_interface") { top_interface();
} else if (render_mode == "physical_buttons") { physical_buttons();
} else if (render_mode == "top_orange_loop") { top_orange_loop();
} else if (render_mode == "back_clips") { back_clips(); }

