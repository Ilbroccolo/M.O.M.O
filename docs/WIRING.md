# ⚡ Guida ai Cablaggi Elettrici

In questo documento spieghiamo come collegare i componenti hardware ai pin dell'ESP32.
*(Qui andrà inserita una foto schematica o uno schema Fritzing per capire al volo i fili)*

## 🔋 1. Alimentazione e Batteria
* **Batteria (+):** Si collega a uno dei piedini esterni dell'interruttore scorrevole.
* **Interruttore (Pin centrale):** Si collega al Pin `VBAT` o `5V` (a seconda della scheda) sul retro del display.
* **Batteria (-):** Si collega direttamente al Pin `GND` del display.

## 🎤 2. Microfono (INMP441)
| Pin INMP441 | Pin ESP32 (Sunton) | Descrizione |
| :--- | :--- | :--- |
| **VDD** | 3.3V | Alimentazione |
| **GND** | GND | Massa |
| **L/R** | GND | Selezione canale (sinistro) |
| **WS** | GPIO X | Word Select |
| **SCK** | GPIO Y | Serial Clock |
| **SD** | GPIO Z | Serial Data (Uscita) |
*(Sostituiremo X, Y e Z con i PIN esatti una volta decisi nel Firmware)*

## 🔊 3. Amplificatore Audio (MAX98357A)
| Pin MAX98357A | Pin ESP32 (Sunton) | Descrizione |
| :--- | :--- | :--- |
| **VIN** | 5V / 3.3V | Alimentazione |
| **GND** | GND | Massa |
| **LRC** | GPIO A | Left/Right Clock |
| **BCLK** | GPIO B | Bit Clock |
| **DIN** | GPIO C | Data In |

I due morsetti a vite verdi sul MAX98357A vanno collegati ai due fili dello Speaker.

## 🎛️ 4. Corona (Encoder Rotativo)
I 3 pin della rotellina si collegheranno a due GPIO liberi per leggere la direzione, e al GND. Il pulsante del clic andrà a un altro GPIO.
