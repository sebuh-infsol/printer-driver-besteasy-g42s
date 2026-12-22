# BESTEASY BE-G42S — Linux CUPS Driver (TSPL)

Open-source CUPS driver for the **BESTEASY BE-G42S** thermal label printer on
Linux (Debian/Ubuntu). Monochrome 203 dpi, CUPS raster → TSPL filter with a
PPD sized for **4×6 shipping labels**.

## Buy the printer

You can buy the BESTEASY BE-G42S thermal label printer on Amazon here:

**https://link.amazon/B0csBueMD**

## Requirements

- Debian / Ubuntu (or any distro with CUPS)
- Packages: `cups`, `cups-filters`, `ghostscript`, `python3`, `libcups2`
- The printer itself, connected by USB (shows up as USB `20d1:7008`)

## Install — quick (.deb, recommended)

```sh
# 1. Install the driver package (resolves the PPD + raster filter into CUPS)
sudo apt install ./printer-driver-besteasy-g42s_1.0-1_all.deb
#    (or: sudo dpkg -i printer-driver-besteasy-g42s_1.0-1_all.deb)

# 2. Plug in the printer over USB and find its CUPS device URI
lpinfo -v | grep -i besteasy
#    example output:
#    direct usb://BESTEASY/BE-G42S?serial=BEG42S21150173

# 3. Create the print queue using YOUR serial's URI from step 2
sudo lpadmin -p BESTEASY-BE-G42S \
  -v "usb://BESTEASY/BE-G42S?serial=BEG42S21150173" \
  -P /usr/share/ppd/besteasy/BE-G42S.ppd -E

# 4. Make it the default printer (optional)
sudo lpadmin -d BESTEASY-BE-G42S

# 5. Test print (uses the bundled test label)
lp -d BESTEASY-BE-G42S test.pdf
```

## Install — manual (without the .deb)

```sh
sudo install -Dm755 rastertobeg42s /usr/lib/cups/filter/rastertobeg42s
sudo install -Dm644 BE-G42S.ppd    /usr/share/ppd/besteasy/BE-G42S.ppd
```

Then create the queue exactly as in steps 2–5 above.

## Rebuild the .deb from source

```sh
./build.sh   # builds printer-driver-besteasy-g42s_1.0-1_all.deb via dpkg-deb
```

## Usage notes

- Default page size: **4×6 in full-bleed** (288×432 pt at 203 dpi).
  Also provided: 4×3 in rotated and 2×4 in rotated labels.
- Print darkness option: `BEDensity` 0–15 (default 8) —
  e.g. `lp -d BESTEASY-BE-G42S -o BEDensity=10 label.pdf`
- Sensor/media option: `BESensor` (default `Keep`).
- This printer is our designated **shipping label printer** — 4×6 labels
  print clean with the bundled `test.pdf`.

## Troubleshooting

- **Printer not in `lpinfo -v`:** check USB cable/power; `lsusb` should show
  `20d1:7008 BESTEASY BE-G42S`. Replug and retry.
- **Jobs stuck/failing:** check `/var/log/cups/error_log` for filter errors,
  and confirm the queue is enabled:
  `lpstat -p BESTEASY-BE-G42S`

## Files

| File | Description |
|---|---|
| `rastertobeg42s` | CUPS raster-to-TSPL filter (Python 3) |
| `BE-G42S.ppd` | CUPS PPD for the BE-G42S |
| `control` | Debian package control file |
| `build.sh` | Builds the `.deb` |
| `printer-driver-besteasy-g42s_1.0-1_all.deb` | Prebuilt driver package |
| `test.pdf` | Test 4×6 label for verification |

## License

Driver code is MIT licensed (see `LICENSE`). BESTEASY and BE-G42S are
trademarks of their respective owners; this is an independent community
driver, not affiliated with the manufacturer. The printer's printed manual
is not redistributed here.
