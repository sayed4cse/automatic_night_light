# Automatic Night Light System Using Arduino UNO

An Arduino UNO night light: a light dependent resistor (LDR) on analog pin A0 measures ambient light, and an LED on digital pin 13 switches on when the reading falls to 400 or below.

**Author:** Md. Abu Sayed, Dept. of Computer Science and Engineering, European University of Bangladesh, Dhaka, Bangladesh (sayed2cse@gmail.com)

This repository accompanies the IEEE-format conference paper *"Automatic Night Light System Using Arduino UNO"* (4 pages).

## How it works

- The LDR and a 1 kΩ resistor (R1) form a voltage divider: LDR on the +5 V side, R1 from the A0 node to GND.
- The 10-bit ADC gives `N` from 0 to 1023. If `N <= 400`, pin 13 is set HIGH (LED on); otherwise LOW (LED off).
- The LED is wired D13 → LED → 1 kΩ resistor (R2) → GND.
- The program prints `N` to the Serial Monitor at 9600 baud. It has no delay and no hysteresis.

## Repository layout

| Path | Contents |
|---|---|
| `src/automatic_night_light.ino` | The Arduino sketch, exactly as used in the project |
| `docs/paper/` | The paper as DOCX and PDF |
| `docs/Literature_Matrix_10_Papers.xlsx` | Literature matrix of the 10 reference papers (objective, method, findings, limitations, relevance) |
| `docs/figures/` | Figures 1–7 of the paper (PNG, 600 dpi) |
| `docs/figure_sources/` | Python (matplotlib) scripts that draw the figures |
| `data/tinkercad_readings.csv` | Serial Monitor readings from the Tinkercad simulation (Table I) |
| `data/bill_of_materials.csv` | Components and cost (Table II) |

## Figures

| File | Paper figure | Source script |
|---|---|---|
| `fig1_components.png` | Fig. 1 Components | `icons_color.py` |
| `fig2_block_diagram.png` | Fig. 2 Block diagram | `mono.py` |
| `fig3_use_case.png` | Fig. 3 Use case diagram | `usecase.py` |
| `fig4_circuit_schematic.png` | Fig. 4 Circuit schematic | `circuit.py` |
| `fig5_flowchart.png` | Fig. 5 Program flowchart | `mono.py` |
| `fig6_adc_vs_ldr_curve.png` | Fig. 6 Calculated ADC value vs. LDR resistance | `curve.py` (uses the same equations as `sim.py`) |
| `fig7_prototype_photos.png` | Fig. 7 Prototype, daylight and night photos | photographs, no script |

The scripts write files under their own names (for example `fig_circuit.png`). Rename them as in the table above if you want to match this repository. To regenerate:

```bash
pip install -r docs/figure_sources/requirements.txt
cd docs/figure_sources
python icons_color.py && python mono.py && python usecase.py && python circuit.py && python curve.py
```

## Hardware (860 BDT, about 6.92 USD at 124.35 BDT/USD)

Arduino UNO (580), breadboard (70), LDR (20), LED (20), resistors (20), jumper wires (70), 9 V battery (80). See `data/bill_of_materials.csv`.

## Results and their limits

- `data/tinkercad_readings.csv` holds readings taken in a **Tinkercad simulation** of this circuit, not measurements on the physical prototype.
- The `serial_value_N` column is read from the Serial Monitor. The A0 voltage and LDR resistance columns are **derived** from `N` with R1 = 1 kΩ and Vref = 5 V. The LED state was seen directly in the screen recordings only for N = 362, 379 and 425 (column `led_observed`); the other rows follow the program rule.
- Light level (lux) and slider positions were not recorded.
- No energy or lux measurements were taken on the physical prototype.
- The single fixed threshold has no hysteresis, so the LED can flicker when the reading hovers around 400.

## Build and run

1. Open `src/automatic_night_light.ino` in the Arduino IDE.
2. Wire the circuit as described above, select Arduino UNO, and upload.
3. Open the Serial Monitor at 9600 baud to see the readings.

To simulate it, build the same circuit in Tinkercad Circuits and paste in the sketch.

## License

No license has been chosen yet. Add one (for example MIT for the code and CC BY 4.0 for the paper and figures) before making the repository public.
