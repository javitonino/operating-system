# Seeed reComputer RK3576 Module Dev Kit

Experimental Home Assistant OS target for the reComputer RK3576 compute
module on Seeed's IO board. Installs to the module's eMMC.

## Build

```sh
scripts/enter.sh make recomputer_rk3576_module
```

The image is written to
`output/images/haos_recomputer-rk3576-module-<version>.img.xz`.

## Flash

You need a rkdeveloptool and a bootloader:
- https://github.com/rockchip-linux/rkdeveloptool
- The bootloader provided by Seeed is broken for me, this is how to build from source

If you want to try, Seeed download is at https://sensecraft.seeed.cc/ai-lab/en/tutorials/rk/module-dev-kit/rk3576/getting-start/module-dev-kit-rk3576-resource-download-summary

Build the bootloader

```sh
git clone --depth 1 https://github.com/rockchip-linux/rkbin.git
cd rkbin
./tools/boot_merger RKBOOT/RK3576MINIALL.ini
```

Connect the USB-C to the PC and then hold the Maskrom button while resetting. Then:

```sh
xz -dk haos_recomputer-rk3576-module-XXX.img.xz
rkdeveloptool db rkbin/rk3576_spl_loader_XXX.bin # Load bootloader
rkdeveloptool wl 0 haos_recomputer-rk3576-module-XXX.img # Flash image
rkdeveloptool rd # Restart
```

## Debugging

The serial console is on the 40-pin header (pin 8 TX, pin 10 RX, pin 6
GND, 3.3 V) at 1500000 8N1.
