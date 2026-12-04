# CJMCU-4232 case with Dupont retention

![Assembled case](images/assembled.png)

A case for the CJMCU-4232 breakout (FT4232HL, USB-A plug to 4× UART) that
holds Dupont jumper wires in place, made for using it as a serial console.

The board sits chip side down, headers up. Its four mounting holes hold
everything together: an M3 screw goes down through a lid tube, through the
board, into a heat-set insert in a tray standoff, so the same four screws
clamp the board and close the case.

Wires are held in two stages:

1. **Comb caps.** A plate screws over each 2×10 header. It's solid except for
   a short slot over the wired positions (`wire_cols`), open at the USB end:
   plug in, slide the cap on, screw it down.
2. **Zip-tie anchors.** Slots through the lid past the far end of each
   header. Tie the wire bundle there, so a yank loads the tie, not the
   crimps.

Row letters (A–D) are debossed in the lid next to each header.

![Top view](images/top_view.png)

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | 1 mm plate with the header windows and mount holes; print this first |
| `tray.stl` | prints upright |
| `lid.stl` | prints upside down, on its flat top |
| `caps.stl` | two comb caps |
| `tray_no_anchors.stl`, `lid_no_anchors.stl` | shorter case without the zip-tie anchors |

The board outline and mounting holes are calipered, but the header positions
were scaled from the vendor's drawing, so check them with the fit test.

## Hardware

- 8× M3 heat-set inserts (Voron M3×5×4 style; measure yours and set
  `insert_d` / `insert_l`)
- 4× M3×8 socket-head screws for the case
- 4× M3×6 screws for the caps

## How this was made

Designed with AI help (Claude) in OpenSCAD, then printed and test-fitted on
the board. It hasn't been fully assembled with the heat-set inserts yet.

## Customizing

`wire_cols` sets which header positions get a wire slot (the default, 2–4, is
GND, TX and RX for a Raspberry Pi debug UART). `wire_d` is your jumper
insulation's diameter. `part` picks what to render in OpenSCAD.

`tools/check.sh` runs collision, single-body and overhang checks on the tray
and lid.
