# M.O.M.O. (My Own Mac O) 🤖🍎

Benvenuti nel repository ufficiale del progetto **M.O.M.O.**!
M.O.M.O. è uno smart companion interattivo da scrivania basato su ESP32-S3, con un'estetica ispirata al design iconico di Apple (linee pulite, alluminio e vetro, display edge-to-edge).

---

## 📁 Struttura del Progetto

Il progetto è suddiviso in due aree principali:

* **`/CAD`**: Contiene tutti i file di progettazione 3D (realizzati in OpenSCAD) per la scocca di M.O.M.O.
  * Il file principale per visualizzare e renderizzare l'intero robot è `momo_enclosure.scad`.
  * Il design include una corona digitale laterale, schermo edge-to-edge e una base elegante.
* **`/Firmware`**: Contiene il codice sorgente (PlatformIO/C++) che gira sul microcontrollore ESP32-S3.
  * Gestisce il display touch capacitivo, l'interfaccia utente (UI), i pulsanti/encoder e l'audio.

---

## 🛒 Bill of Materials (Lista della Spesa Hardware)

Per costruire M.O.M.O. hai bisogno dei seguenti componenti hardware. Molti di questi possono essere trovati su AliExpress a prezzi molto accessibili:

### 1. Cuore del Sistema (Microcontrollore + Display)
* **Pezzo:** Display Sunton ESP32-S3 da 4.3" Capacitivo IPS.
* **Codice / Sigla esatta:** `ESP32-8048S043C` (la "C" indica Touch Capacitivo).
* **Descrizione:** È il pezzo più importante. La scheda gialla ha integrato sia lo schermo IPS da 4.3 pollici ad alta risoluzione, sia il chip ESP32-S3 con Wi-Fi e Bluetooth.

### 2. Audio (Voce e Orecchie)
* **Microfono:** Modulo `INMP441 I2S`. Un piccolo modulo rotondo omnidirezionale per catturare la voce.
* **Amplificatore Audio:** Modulo `MAX98357A I2S 3W`. Necessario per amplificare il suono in uscita dall'ESP32.
* **Altoparlante (Speaker):** Micro Speaker da `1W 8 Ohm`. (Misure ideali: quadrati o rettangolari compatti, es. 15x15mm o 15x10mm, spessore massimo ~4mm).

### 3. Alimentazione e Controllo
* **Batteria LiPo:** Batteria ricaricabile da 3.7V.
  * **Sigla raccomandata:** `504050` (Spessore: 5mm, Larghezza: 40mm, Lunghezza: 50mm). **Attenzione:** non superare i 5mm di spessore per non avere problemi di spazio nel case!
* **Interruttore Accensione:** Mini Slide Switch `SS12D00` (Modello a foro passante / THT con 3 pin standard). Serve per tagliare fisicamente la corrente dalla batteria.
* **Rotellina (Encoder):** Mouse Scroll Wheel Encoder (diametro 9mm) o un Rotary Encoder super compatto.

---

## 🛠️ Come Contribuire e Utilizzare il Progetto

### Modifiche al CAD (Modello 3D)
1. Installa [OpenSCAD](https://openscad.org/).
2. Apri il file `/CAD/momo_enclosure.scad`.
3. Esporta in formato `.stl` per la stampa 3D le singole componenti (commentando/decommentando le parti nel codice).

### Modifiche al Firmware (Codice)
1. Installa VSCode e l'estensione **PlatformIO**.
2. Apri la cartella `/Firmware` con PlatformIO.
3. Collega lo schermo Sunton ESP32 al PC tramite cavetto USB-C.
4. Compila (Build) e carica (Upload) il codice.

---

*Progetto ideato e realizzato in collaborazione con Antigravity (AI).*
