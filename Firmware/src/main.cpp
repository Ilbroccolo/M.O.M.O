#include <Arduino.h>

// M.O.M.O. Firmware - Initial Setup
// ESP32 based smart companion

void setup() {
    Serial.begin(115200);
    delay(1000);
    
    Serial.println("\n==============================");
    Serial.println("  M.O.M.O. System Booting...  ");
    Serial.println("==============================");
    
    // Inizializzazione Display
    // TFT.begin();
    
    // Inizializzazione Pin per i 3 bottoni
    // pinMode(BTN_1, INPUT_PULLUP);
    // pinMode(BTN_2, INPUT_PULLUP);
    // pinMode(BTN_3, INPUT_PULLUP);
    
    // Inizializzazione Encoder rotativo
    // ...
    
    Serial.println("M.O.M.O. is ready!");
}

void loop() {
    // Gestione animazione occhi / schermo
    
    // Gestione input utente (bottoni / rotella)
    
    delay(10);
}
