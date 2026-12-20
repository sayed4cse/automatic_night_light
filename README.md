# Automatic Night Light System Using BC547 or IC7400

A low-cost, LDR-based automatic night light implemented in two ways, with an IEEE-format paper.

- **Design 1:** a soldered circuit. An LDR voltage divider drives an LED through a BC547 transistor.
- **Design 2:** a breadboard circuit. One gate of an IC7400 NAND chip, with its inputs tied together, acts as an inverter on an LDR voltage divider.
- **Demonstration:** a two-lane road model with street lights and a foot overbridge, operated with both circuits.

## Status

Work in progress. The evidence in the paper is **qualitative**: a breadboard test of the IC7400 design (Fig. 5) and the road model (Fig. 6). No measured values are included yet. The list of what is still needed is in [`docs/OPEN_ISSUES.md`](docs/OPEN_ISSUES.md).

## Repository layout

| Path | Contents |
|---|---|
| `paper/` | IEEE-format paper (`.docx` and `.pdf`, 4 pages) |
| `figures/` | Figures 1-6 as used in the paper (PNG, and vector PDF for the drawn figures 1-4); see `figures/README.md` |
| `code/figures/` | Python (matplotlib) scripts that regenerate Figs. 1-4 exactly |
| `code/analysis/` | Design calculations (switching threshold, LED current, BDT to USD) and a measurement summary script |
| `code/tests/` | Unit tests for the calculations |
| `hardware/` | Bill of materials (`bom.csv`) and circuit notes |
| `measurements/` | Empty measurement template for the data still to be collected |
| `literature/` | Literature matrix (`.xlsx` and `.csv`) and `references.bib` for the 10 cited papers |
| `docs/` | Revision report with quality assessment, and the open-issues list |

## Quick start

```bash
pip install -r requirements.txt

make figures   # regenerate Figs. 1-4 into figures/
make test      # run the unit tests
make bom       # print the bill of materials in BDT and USD

python code/analysis/switching_threshold.py --r1 10000 --vcc 9
python code/analysis/led_current.py --vcc 9 --vf 2.0 --r2 100   # V_F: use your LED datasheet value
python code/analysis/analyze_measurements.py                    # after filling the measurement CSV
```

Without `make`, run the same commands from the files in `code/`. The figure scripts use Times New Roman if installed, otherwise Liberation Serif or DejaVu Serif, so spacing can differ slightly between machines.

## What the calculations say (from the paper, no measured data)

For the BC547 design, with R1 = 10 kOhm and a 9 V supply, the LED turns on when the LDR resistance rises above R_th = V_BE R1 / (V_CC - V_BE), about 0.84 kOhm for V_BE = 0.7 V. This follows from the circuit equations only; it has not been checked against measurements.

## How to cite

See `CITATION.cff`. The paper is not yet published; update the citation after publication.

## Licence

- Code, documentation, templates, bill of materials and bibliography: MIT licence (`LICENSE`).
- The paper and its figures: all rights reserved by the author until publication. If the paper is published by IEEE or another publisher, check the copyright and self-archiving policy before keeping the PDF public.

## Author

Md. Abu Sayed, Dept. of Computer Science and Engineering, European University of Bangladesh, Dhaka, Bangladesh. sayed2cse@gmail.com
