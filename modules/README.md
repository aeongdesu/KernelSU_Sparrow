# KernelSU modules

- `dfroot_boot_helper`\
Allows df.root to run on boot on PICO OS via ProcessIntercept DeviceOwner UID match

- `no_matrix`\
why would i need login to use 3rd party vr apps


## auto builds
https://github.com/aeongdesu/KernelSU_Sparrow/releases/tag/ksu_modules

## dead

- ~~old `dfroot_boot_helper`~~\
better than dfroot_whitelist trust\
whitelisting at boot, and set dfroot as not vr app so able to run on headset

- ~~`dfroot_whitelist`~~\
`ProcessIntercept` blocks 3rd party process starts triggered by boot broadcasts, so DFRoot `BootReceiver` is refused at `LOCKED_BOOT_COMPLETED / BOOT_COMPLETED` unless the package is on PICO VR whitelist\
so this module just adds dfroot app to whitelist\
please make sure **start on boot** option enabled in dfroot app!
