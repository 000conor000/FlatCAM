LED Blinker Test PCB
====================

This is a simple test PCB for FlatCAM featuring a basic LED circuit.

Files:
------
- led_blinker.gtl  - Top copper layer (Gerber)
- led_blinker.drl  - Drill file (Excellon)
- led_blinker.gko  - Board outline (Gerber)

Board Specifications:
--------------------
- Size: 30mm x 20mm
- Units: Metric (millimeters)

Circuit:
--------
A simple LED circuit with:
- 2-pin power header (VCC, GND)
- 1x resistor (0805 SMD footprint)
- 1x LED (5mm through-hole)
- Ground connection

How to Use in FlatCAM:
---------------------
1. File > Open Gerber... > select led_blinker.gtl
2. File > Open Excellon... > select led_blinker.drl
3. File > Open Gerber... > select led_blinker.gko (for board outline)

Then you can:
- Generate isolation toolpaths from the copper layer
- Generate drilling G-code from the drill file
- Generate board cutout from the outline
