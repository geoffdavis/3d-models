# 3D models

Parametric OpenSCAD designs for things around the house and the printers.
Each folder has the `.scad` source, ready-to-print STLs and a README.

| Design | What it is |
| --- | --- |
| [rpi-din-mount](rpi-din-mount/) | Raspberry Pi DIN rail mount for M2.5 hex standoffs, for the Voron 2.4 `pcb_din_clip` |
| [switchbot-mortise-adapter](switchbot-mortise-adapter/) | Adapter that lets a SwitchBot Lock turn the lever of a 1930s mortise lock |
| [cjmcu-4232-case](cjmcu-4232-case/) | Case for a CJMCU-4232 (FT4232H) USB-to-4×UART board, with Dupont wire retention |
| [minka-rf-enclosure](minka-rf-enclosure/) | Wall-mount case for a D1 Mini32 + CC1101 + OLED shield stack (Minka Aire RF fan bridge) |
| [typhon-grom-light-mount](typhon-grom-light-mount/) | Crash-resistant front and rear LED mounts for an Arrma Typhon Grom RC car |

## Building

The STLs and preview images are generated from the sources. With OpenSCAD
2024 or newer on your `PATH`:

```sh
make
```

Each `.scad` file also works in the OpenSCAD Customizer if you want to change
a dimension for your own hardware.

## License

Everything here is licensed under
[Creative Commons Attribution-ShareAlike 4.0 International](https://creativecommons.org/licenses/by-sa/4.0/)
(CC BY-SA 4.0); see [LICENSE](LICENSE). Credits for designs based on other
people's work are in the README of each design.
