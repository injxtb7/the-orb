# Grok Pod

A desk-sized body for Grok Bots: a 3D-printed orb with a round face, a microphone, and a Raspberry Pi inside.

The Grok Pod (also called the Desk Orb) is a small physical companion for a team of Grok Bots. It sits on a desk, shows the bot on a round 2.8-inch screen, listens through a USB microphone, and speaks through an existing Bluetooth speaker. The shell is a closed ellipsoid — no ports stick out of the sides — designed in OpenSCAD and printed in black PLA. It is inspired by Nestor Ramos's desk pod for Grok Bot. This is the hardware. It is not the bots themselves.

## What it does

Once the electronics are installed and the software is set up, the Pod is meant to:

- Show a Grok Bot on a 480×480 round IPS display (the screen is not a touch screen)
- Take voice in through a mini USB microphone recessed in the back
- Play voice out through a Bluetooth speaker already on hand (the shell has no built-in speaker)
- Run on a Raspberry Pi 4, on the local network, so it can be reached from a phone after the first boot

None of that software is running yet. The printed shell is in hand; the computer and screen are still on order or waiting to be ordered. See [Build status](#build-status).

## Hardware

The body is an ellipsoid about 124 mm wide, 124 mm tall, and 152 mm deep, with a 92 mm flat face, a flat foot, and a 2.2 mm wall. It splits into three printed parts: a front half (display window and bezel), a back half (vents, Pi tray, and a rear window for USB and the microphone), and a small snap-in cover for that rear window. Cables for the screen run through an internal well, so the outside of the shell stays closed on the sides.

The shell is designed around these parts:

| Part | Role | Status (5 Dec 2026) |
| --- | --- | --- |
| 3-part PLA shell (front, back, cover) | Enclosure, printed in black on a Prusa i3 MK3S+ | Printed and picked up. Front and back assemble; the snap-in cover was tight on the first try |
| Elecrow 2.8-inch round IPS display, model DLH04828B | 480×480 face (ST7701S, CNC aluminum housing, Ø89.5 × 10 mm). Mini-HDMI and USB-C sit on the rim | Selected, not yet ordered |
| Raspberry Pi 4 Model B, 2 GB | The computer, running Raspberry Pi OS | Selected, not yet ordered |
| Official 15 W USB-C power supply | Power for the Pi. The cable leaves through a slot in the bottom | Selected, not yet ordered |
| 32 GB microSD card with Raspberry Pi OS | System storage | Selected, not yet ordered |
| Aluminum heatsinks for the Pi 4 | Cooling inside the closed shell | Selected, not yet ordered |
| Right-angle USB-C cable, 90° mini-HDMI and micro-HDMI adapters, and a short FFC ribbon | Keep the screen and power connections inside the shell | Ordered; not yet arrived |
| Mini USB microphone | Voice in, in the Pi's USB 2.0 port, through the rear window | Ordered; not yet arrived |
| Existing Bluetooth speaker | Voice out | Already on hand |

A USB keyboard is planned only for the first boot, to join a Wi-Fi network, if one is not already on hand.

The design source is an OpenSCAD model, with STLs for the three parts, sliced at 0.20 mm for a Prusa i3 MK3S+. Those files are in the `cad/` folder.

## Software

The plan is for the Pi to run a Grok Bot client on Raspberry Pi OS. After the first boot with a keyboard, day-to-day work is meant to be done over SSH from a phone (Termius), using copy-and-paste commands.

No client software has been written or installed. There is no firmware in this project yet. That work starts after the Pi and the screen arrive.

## Build status

As of 5 December 2026:

**Done**

- Closed-shell design for the Elecrow 2.8-inch round display and a Raspberry Pi 4, with an internal cable well and no holes in the sides
- OpenSCAD source, STLs, and print files
- The three-part shell, printed in black PLA at a public library maker space and picked up on 5 December 2026. The print came out clean. There are minor white scuffs on the front rim, likely from support removal. The front and back were assembled for the photos below

**In progress**

- The snap-in rear cover did not click in on the first try. The hooks in the design are very small, and a slightly soft PLA print can end up too loose. A small amount of glue or a later print with larger hooks would hold it
- Cables, adapters, and the microphone have been ordered and are on the way
- The Raspberry Pi kit (board, power supply, microSD, heatsinks) and the Elecrow screen have been chosen but are not yet ordered

**Not started**

- Fitting the screen and the Pi into the shell (they are not in hand)
- First boot, Wi-Fi, and SSH
- The Grok Bot client and any face or voice software

A related pocket-sized handheld is a separate project and is not part of this build.

## Photos

Photos of the printed shell are coming soon.

CAD previews of the current design (the model is shown light; the printed shell is black):

![CAD render of the assembled orb from the front](images/render-front.png)

*Assembled front.*

![CAD render of the assembled orb from the back, with the rear window and a microphone](images/render-back.png)

*Assembled back, with the rear window and microphone.*

![Exploded CAD render of the front and back halves, with a Pi inside the back](images/render-exploded.png)

*Exploded view of the two main halves. The third part is the small snap-in cover for the rear window.*

![Section CAD render showing how the screen and Pi sit inside the shell](images/render-section.png)

*Section, showing how the screen and the Pi sit in the shell.*

## Credit

Built by Nicholas, founder of Ozark Hollow Game Co., with a team of Grok Bots.
