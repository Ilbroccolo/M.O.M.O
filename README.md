<div align="center">
  <img src="assets/banner.png" alt="M.O.M.O. Banner" width="800">
  <h1>M.O.M.O. (My Own Mac O) 🤖🍎</h1>
  <p><b>Uno smart companion interattivo da scrivania con design minimale ed elegante.</b></p>

  ![ESP32-S3](https://img.shields.io/badge/Microcontrollore-ESP32--S3-orange?style=flat-square)
  ![C++](https://img.shields.io/badge/Linguaggio-C++-blue?style=flat-square)
  ![OpenSCAD](https://img.shields.io/badge/CAD-OpenSCAD-yellow?style=flat-square)
  ![PlatformIO](https://img.shields.io/badge/IDE-PlatformIO-lightgrey?style=flat-square)
</div>

---

## 🌟 Cos'è M.O.M.O.?
M.O.M.O. è un piccolo robot da scrivania open-source con uno schermo touch edge-to-edge. Nato per essere un assistente visivo e vocale elegante, si ispira al design iconico dei prodotti Apple: linee pulite, nessun tasto inutile e un'interazione fluida tramite un'unica corona digitale laterale.

*(Inserisci qui nella cartella `assets/` una gif animata `demo.gif` del robot in azione e de-commenta la riga sotto)*
<!-- <img src="assets/demo.gif" alt="M.O.M.O. Demo" width="400"> -->

### ✨ Funzionalità Principali
- **Schermo Edge-to-Edge:** Interfaccia touch vibrante su display IPS da 4.3".
- **Comandi Vocali:** Microfono I2S integrato per interazioni naturali.
- **Audio di Qualità:** Amplificatore digitale per feedback sonori.
- **Corona Digitale:** Rotellina di scorrimento laterale per il controllo del volume e dei menu.

---

## 📂 Struttura del Repository

- 📁 **`assets/`**: Immagini, loghi e GIF animate per la documentazione.
- 📁 **`CAD/`**: I file di progettazione 3D (OpenSCAD).
  - `src/`: I file sorgente (da modificare).
  - `stl/`: I file esportati e pronti per la stampa 3D.
- 📁 **`docs/`**: Guide dettagliate per il montaggio e i cablaggi.
- 📁 **`Firmware/`**: Il codice sorgente PlatformIO in C++ che anima l'ESP32.

---

## 🛒 Hardware & Bill of Materials (BOM)

Tutti i componenti necessari sono facilmente reperibili su AliExpress.

| Componente | Specifiche / Modello Consigliato | Note Aggiuntive |
| :--- | :--- | :--- |
| **Display + Cervello** | `ESP32-8048S043C` (Sunton 4.3" IPS) | Assicurati che abbia il Touch Capacitivo ("C"). |
| **Microfono** | `INMP441` (Modulo I2S) | Modulo rotondo omnidirezionale. |
| **Amplificatore Audio** | `MAX98357A` (I2S 3W Class D) | Amplificatore essenziale per lo speaker. |
| **Altoparlante** | Micro Speaker `1W 8 Ohm` (15x15mm) | Formato ultra-compatto. |
| **Batteria LiPo** | `504050` (3.7V, ~1000mAh) | Spessore max: 5mm. Dimensione: 50x40mm. |
| **Interruttore Accensione**| `SS12D00` (Mini Slide Switch SPDT) | Modello a foro passante (THT), 3 pin lunghi. |
| **Corona (Rotella)** | Mouse Scroll Wheel Encoder (9mm) | Per l'interazione meccanica laterale. |

---

## 🛠️ Come Iniziare (Quick Start)

### 1. Stampa 3D
Tutti i file `.stl` pronti da mandare allo slicer (Cura, PrusaSlicer) si trovano in `CAD/stl/`.
Consigliamo di stampare la scocca principale in PLA Matte o PETG per una finitura elegante.

### 2. Assemblaggio e Saldature
Per collegare tutti i fili in maniera corretta, segui scrupolosamente le nostre guide testuali e fotografiche:
👉 **[Leggi la Guida al Montaggio e ai Cablaggi](docs/WIRING.md)**

### 3. Installazione Firmware
1. Installa [VSCode](https://code.visualstudio.com/) e l'estensione **PlatformIO**.
2. Apri la cartella `Firmware/`.
3. Collega lo schermo Sunton al PC tramite USB-C.
4. Clicca su **Upload** per caricare il codice!

---
*Progetto realizzato da Joseph Zucchelli con la collaborazione di Antigravity.*
