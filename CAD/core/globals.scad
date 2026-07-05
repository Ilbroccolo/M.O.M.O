// globals.scad
// All units in mm

$fn = 40; 
epsilon = 0.02; // Z-Fighting prevention factor

// --- GLOBAL PARAMETERS ---
width = 120;
height = 76;
depth = 32;
corner_radius = 8;
wall_thickness = 2.4; 
shell_thickness = 2.4; 
clearance = 0.25; // Slip-fit
press_fit = 0.1;  // Incastri stretti

// --- HARDWARE DIMENSIONS ---
// Sunton ESP32 4.3" o 4.0" (Display + PCB)
sunton_w = 100;
sunton_h = 56;
sunton_d = 4;

// Batteria LiPo (50x40x5mm)
batt_w = 50;
batt_h = 40;
batt_d = 5;

// Microfono INMP441 (Diametro 14mm)
mic_d = 14;
mic_h = 2;

// Amplificatore MAX98357A
amp_w = 18;
amp_h = 18;
amp_d = 3;

// Speaker 
speaker_w = 15;
speaker_h = 15;
speaker_d = 4;
