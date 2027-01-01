# nextgl

A test build of the ZX Spectrum Next core for the **KS3 (issue 5 board)** with a 1080p or 720p HDMI picture. While NextZXOS runs, its text is
redrawn with high-resolution letters. The HDMI sound can be made louder or quieter.

**Only the core is changed. The ROMs are untouched:** NextZXOS, 48K, 128K and the rest run from the same files on your SD card as before, and
so does the firmware (`TBBLUE.FW`). The new letters are drawn by the core on their way to the screen.

Unofficial: based on the [official core](https://gitlab.com/SpectrumNext/ZX_Spectrum_Next_FPGA), not made or supported by its authors.

**Latest update (31 December 2026, build 68205f53):** timing improvements.

## The keys

Hold the **NMI button** on the Next and press a key:

| Keys | What it changes | Each press goes to the next |
|---|---|---|
| **NMI + 2** | **Picture size** | normal → **1080p** → **720p** → normal |
| **NMI + 3** | **Spectrum timing, 50 or 60 Hz** | 60 Hz → 50 Hz → 60 Hz (or the other way round) |
| **NMI + 7** | **Letters**, in 1080p and 720p | smooth → original → smooth |
| **NMI + P** | **HDMI volume up** | one step louder, up to 400% |
| **NMI + O** | **HDMI volume down** | one step quieter, down to 0% (silent) |

After each of these keys a small box on the HDMI picture shows the picture size, the letters and the HDMI volume for a few seconds.

- **NMI + 2:** the display may need a few seconds to show the new picture. If it stays black, press NMI + 2 again: from 1080p you get 720p, from 720p the normal picture.
- **NMI + 3** works as in the official core. With the Next's usual HDMI setting the display gets 60 Hz in both positions (1080p: 30 pictures a second); in the 50 Hz position the Spectrum then runs about 20% fast.
- **NMI + 7** in the normal picture sets the scanlines, as in the official core.
- **PS/2 keyboard:** hold **F9** instead of the NMI button. F2 and F7 alone do nothing.
- A short press of RESET keeps the picture size chosen with NMI + 2. After a power-off the Next starts with the official core; nextgl then starts with the normal picture again.

## HDMI volume

**NMI + P** is louder, **NMI + O** is quieter, in the normal picture, 1080p and 720p:

0% (silent) · 25% · 50% · **100%** · 150% · 200% · 300% · 400%

- 100% is the official core's level. It is back at **100% after every RESET** and power-off; the setting isn't saved.
- **Loud mixes can distort at high settings:** beeper and AY music together from about 300%, sampled sound with three AY chips from about 200%. If it sounds
  rough, go down a step and turn up the TV instead.
- Turn the TV or amplifier down before you try the high steps.
- From NextBASIC: `REG 234,n` sets it, with n from 0 (silent) to 7 (400%); 3 is 100%. This doesn't show the box.
- It changes the HDMI sound only, not the headphone socket.

## 1080p or 720p?

| | 1080p | 720p |
|---|---|---|
| Each Next pixel becomes | 4x4 pixels | 3x3 pixels |
| Pictures a second | 30 | 60 |
| Good for | the sharpest letters | displays that refuse 1080p at 30 Hz, and fast games |

Both have smooth letters and sound.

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

- **1080p and 720p:** every Next pixel becomes an exact square (512-pixel-wide modes: see the limits), with the Next's sound over HDMI.
- **Letters:** NextZXOS's own characters are recognised and drawn in DejaVu Sans Mono. Graphics and unknown fonts stay as they are.
- **48K, 128K and the other older modes** keep their own letters. So do the start screen and the core list.
- **It starts with the normal picture.** You choose 1080p or 720p yourself, with NMI + 2.

## Install

**KS3 only.** Don't install it on a KS1 or KS2. Your monitor or TV must accept 1080p at 30 Hz or 720p at 60 Hz.

1. Copy the folder `machines/nextgl` from this repository into the `machines` folder on the Next's SD card, so that you have
   `machines/nextgl/core3.bit` and `machines/nextgl/core.cfg`. Eject the card safely.
   You don't need to copy any ROM files. The core uses the ones already in `machines/next` on your card. If the core list says
   "No ROM files in /machines/nextgl", that's normal: press BREAK and start the core.
2. Switch the Next on and press **C** at the start screen ("Press C for extra cores").
3. Move to a free slot. **Whatever is in the slot you choose is replaced.** Press **SPACE**, choose **Next 1080p/720p test**, press **ENTER**, and wait
   until it has finished. Don't switch off while it writes.
4. Back in the list, select the slot and press **ENTER** to start the core.
5. Press **NMI + 2** for 1080p, and again for 720p.

**Updating from an earlier version?** Replace both files in `machines/nextgl`, then do steps 2 to 4 with the slot nextgl is in already.

The official core in slot 1 isn't changed, and the Next still starts with it at power-on. To remove nextgl, erase its slot in the same list and
delete the folder.

## No picture?

- Press **NMI + 2** again, up to twice, to get back to the normal picture. Or switch the Next off and on: it starts with the official core.
- Some displays may dislike the sound in the signal: `hdmisound=0` in `machines/next/config.ini` turns it off in 1080p and 720p.
- With `scandoubler=0` in `config.ini` (used for some RGB screens), nextgl starts in 1080p instead of the normal picture when the Next is set to HDMI, and with scanlines switched on as well, in 720p.

## Known limits

- Tested on one KS3, with one monitor and one capture device. Two games (Warhawk and TX-1696) were tried in all three pictures, only their title and menu screens.
- The headphone socket wasn't tested with the volume keys.
- A true 50 Hz signal (720p at 50 Hz, 1080p at 25 Hz) is in the core but untested on a board. The usual HDMI setting never uses it.
- The box with the volume has its own plain letters, also when smooth letters are on. It isn't shown on VGA.
- The smallest high-resolution text (5 pixels wide or less) keeps its original letters.
- 720p leaves out the outermost 8 lines at the top and bottom of the Next's 320x256 picture: a strip of the border, or of full-size Layer 2 and tilemap screens. 1080p shows them all.
- In the 512-pixel-wide modes, 720p has to blend neighbouring pixels, except in the smooth letters.
- Fast movement can look less smooth in 1080p, as there are half as many pictures a second. 720p shows all of them.
- In 1080p and 720p the VGA socket carries a 15 kHz signal, which most VGA monitors don't show.

## Source and build

[`source/`](source) has the full patch against official commit `19bd117856bb522e93f65d47bbe79677ff6488bd`, and the build script (Vivado 2023.2):

```
git clone https://gitlab.com/SpectrumNext/ZX_Spectrum_Next_FPGA.git
cd ZX_Spectrum_Next_FPGA
git checkout 19bd117856bb522e93f65d47bbe79677ff6488bd
git apply /path/to/nextgl-68205f53.patch
vivado -mode batch -source /path/to/build_ks3_hd.tcl -tclargs \
  "$PWD/cores/zxnext/synth-zxnext/zxnext-issue5/zxnext-issue5.xpr" /path/to/reports
```

- `nextgl-68205f53.patch`: everything.
- `nextgl-68205f53-changed-files-only.patch`: for reading, only the changes to the official files.

The patched sources are the ones `core3.bit` was built from (SHA-256 in `machines/nextgl/SHA256SUMS`). A rebuilt file need not be byte-identical.

## Licence

GPL-3.0-or-later, as the official core: see [LICENSE](LICENSE). The official core is copyright its authors, among them Alvin Albrecht and Fabio
Belavenuto. Four of its HDMI files, by Alexey Spirkov, carry their own notice: free for non-commercial use, in source and binary form; ask him about anything else. They are in
this build too, so please don't sell it.

The letters are drawn from [DejaVu Sans Mono](https://dejavu-fonts.github.io/License.html). No Spectrum or NextZXOS ROM is included: the core only
has checksums of the characters it recognises.
