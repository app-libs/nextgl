# nextgl

A test build of the ZX Spectrum Next core for the **KS3 (issue 5 board)** with a 1080p HDMI picture. While NextZXOS runs, its text is
redrawn with high-resolution letters.

**Only the core is changed. The ROMs are untouched:** NextZXOS, 48K, 128K and the rest run from the same files on your SD card as before, and
so does the firmware (`TBBLUE.FW`). The new letters are drawn by the core on their way to the screen.

Unofficial: based on the [official core](https://gitlab.com/SpectrumNext/ZX_Spectrum_Next_FPGA), not made or supported by its authors.

## Before and after

| | |
|---|---|
| **Before:** official core | ![Official core, close-up](images/closeup-before.png) |
| **After:** nextgl, 1080p | ![nextgl, close-up](images/closeup-after.png) |

The close-ups are cut from the full screens below and scaled to the same size.

**Before:** the official core's HDMI picture, stretched to 16:9 by the capture device.

![Official core, Welcome page](images/welcome-before.png)

**After:** nextgl in 1080p, captured from a KS3.

![nextgl, Welcome page](images/welcome-after.png)

![nextgl, NextZXOS menu](images/menu-after.png)

## What it does

- **1080p:** every Next pixel becomes an exact 4x4 block, with the Next's sound over HDMI. 30 pictures a second in 60 Hz mode, 25 in 50 Hz mode.
- **Letters:** NextZXOS's own characters are recognised and drawn in DejaVu Sans Mono. Graphics and unknown fonts stay as they are.
- **48K, 128K and the other older modes** keep their own letters. So do the start screen and the core list.
- **It starts with the normal picture.** You switch 1080p on yourself.

## Install

**KS3 only.** Don't install it on a KS1 or KS2. Your monitor or TV must accept 1080p at 30 Hz (or 25 Hz).

1. Copy the folder `machines/nextgl` from this repository into the `machines` folder on the Next's SD card, so that you have
   `machines/nextgl/core3.bit` and `machines/nextgl/core.cfg`. Eject the card safely.
   You don't need to copy any ROM files. The core uses the ones already in `machines/next` on your card. If the core list says
   "No ROM files in /machines/nextgl", that's normal: press BREAK and start the core.
2. Switch the Next on and press **C** at the start screen ("Press C for extra cores").
3. Move to a free slot. **Whatever is in the slot you choose is replaced.** Press **SPACE**, choose **Next 1080p test**, press **ENTER**, and wait
   until it has finished. Don't switch off while it writes.
4. Back in the list, select the slot and press **ENTER** to start the core.

The official core in slot 1 isn't changed, and the Next still starts with it at power-on. To remove nextgl, erase its slot in the same list and
delete the folder.

## Use

- **NMI button + 2** switches 1080p on and off.
- **Black screen?** Press NMI + 2 again, or switch the Next off and on: it starts with the official core.
- Still no picture? Some displays may dislike the sound in the signal: `hdmisound=0` in `machines/next/config.ini` turns it off.

## Known limits

- Tested on one KS3, with one monitor and one capture device. 25 Hz (50 Hz mode) is untested on a board.
- Fast movement can look less smooth in 1080p, as there are half as many pictures a second.
- In 1080p the VGA socket carries a 15 kHz signal, which most VGA monitors don't show.

## Source and build

[`source/`](source) has the full patch against official commit `19bd117856bb522e93f65d47bbe79677ff6488bd`, and the build script (Vivado 2023.2):

```
git clone https://gitlab.com/SpectrumNext/ZX_Spectrum_Next_FPGA.git
cd ZX_Spectrum_Next_FPGA
git checkout 19bd117856bb522e93f65d47bbe79677ff6488bd
git apply /path/to/nextgl-77311455.patch
vivado -mode batch -source /path/to/build_ks3_hd.tcl -tclargs \
  "$PWD/cores/zxnext/synth-zxnext/zxnext-issue5/zxnext-issue5.xpr" /path/to/reports
```

- `nextgl-77311455.patch`: everything.
- `nextgl-77311455-changed-files-only.patch`: for reading, only the changes to the official files.

The patched sources are the ones `core3.bit` was built from (SHA-256 in `machines/nextgl/SHA256SUMS`). A rebuilt file need not be byte-identical.

## Licence

GPL-3.0-or-later, as the official core: see [LICENSE](LICENSE). The official core is copyright its authors, among them Alvin Albrecht and Fabio
Belavenuto. Four of its HDMI files, by Alexey Spirkov, carry their own notice: free for non-commercial use, in source and binary form; ask him about anything else. They are in
this build too, so please don't sell it.

The letters are drawn from [DejaVu Sans Mono](https://dejavu-fonts.github.io/License.html). No Spectrum or NextZXOS ROM is included: the core only
has checksums of the characters it recognises.
