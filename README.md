# RISC OS on Linux for x86-64 PCs

RISC OS 5 as a bootable USB image for ordinary 64-bit Intel and AMD PCs and
laptops (BIOS or UEFI). It runs on Debian 13 and Debian's own
kernel, so graphics, Wi-Fi, Ethernet, sound, USB, touchpads, SATA and NVMe use
the drivers Linux already has. Start it from the stick, or install it to the
machine's disk.

This is an **experimental release**. Please report what does and doesn't work,
with the make and model of your machine, in the [issue tracker](https://github.com/radrestoration/riscos-x86-64/issues).

Published by Rad Restoration. Source code is not kept here: see
[Source and licences](#source-and-licences).

## Credits

This builds on [RISC OS on Linux](https://github.com/adyoull/riscos-linux) by
Andrew Youll, which in turn builds on Timothy Baldwin's
[Linux port of RISC OS](https://github.com/TimothyEBaldwin/RISC_OS_Linux_Source).
RISC OS is from [RISC OS Open](https://www.riscosopen.org/).

This work is being done in coordination with projects by [Andrew Youll](https://github.com/adyoull/) and [David Sharp](https://github.com/davidpsharp/).

## Screenshots

<p align="center">
  <img src="screenshots/desktop.png" alt="The desktop, with Apps and the x86-64 programs" width="45%">
  <img src="screenshots/openttd.png" alt="OpenTTD running on the desktop" width="45%">
  <img src="screenshots/netsurf.png" alt="NetSurf" width="45%">
  <img src="screenshots/benchmark.png" alt="The benchmark built for ARM and for x86-64" width="45%">
</p>

## What you need

* A 64-bit Intel or AMD PC or laptop with 1 GB of memory or more.
* A USB stick of 4 GB or more. **Everything on it will be erased.**

## What this is

RISC OS 5.31 (ROOL's development version, in the Linux port) with ROOL's 5.30 applications disc and extras from
the Raspberry Pi disc, running under QEMU on top of a minimal Debian Linux base. It should work on most 64-bit PCs
from the last 20 years or so. Intel Macs may work, but none has been tried.

The setup is broadly like the Classic environment in Mac OS X, although there are lots of differences in the
details.

This image also contains some experimental items compiled directly to x86-64, more on that below, which will be interesting 
if you are familiar with RISC OS already. 

## Things worth knowing about RISC OS

RISC OS is heavily mouse-driven - there's limited keyboard control, and so you will 
need a three-button input method, since menu is on the middle button, and you need this to do anything useful. 

You should also understand that RISC OS is primarily (although there are some exceptions) a cooperatively multitasking
operating system, and memory protection has never been its strong point. Nevertheless, the user interface is generally
considered very powerful, and if you've not used RISC OS before, it's a chance to see something different. 

## Getting started

1. Download `riscos-x86_64-usb-<version>.zip` from
   [Releases](https://github.com/radrestoration/riscos-x86-64/releases). `SHA256SUMS` there lists its checksum.
2. Write it to the stick. [balenaEtcher](https://etcher.balena.io/) takes the
   zip as it is. With other tools, unzip it first and write the `.img`
   (Rufus: DD mode). On Linux:

       unzip -p riscos-x86_64-usb-<version>.zip riscos-x86_64-usb.img |
           sudo dd of=/dev/sdX bs=4M conv=fsync status=progress

   Replace `/dev/sdX` with the stick. Check it carefully: `dd` overwrites
   whatever you name.
3. Start the machine from the stick, using its boot menu (often F12, Esc or F2
   at power-on; on a Mac, hold Option). BIOS ("legacy", "CSM") and UEFI both work. The image uses Debian's
   signed Secure Boot files, but not every machine may accept them: if yours
   refuses, turn Secure Boot off.
4. Choose `RISC OS on Linux` from the menu, or wait three seconds. The second
   entry shows all the kernel's messages, for when something is wrong.

On the first start the system grows to fill the stick. What you save, and the
Wi-Fi networks you join, stay on it.

## Setting up the network and keyboard

Both are in Configuration: open `HardDisc4` from the icon bar, then
double-click `!Boot`.

### Network

Choose **Linux network**. (The icon called just "Network" is RISC OS's own, and
is not the one to use here.)

<p align="center">
  <img src="screenshots/linux-network.png" alt="The Linux network window" width="45%">
</p>

A wired connection with DHCP needs nothing doing. For Wi-Fi:

1. Click `Scan...` and choose your network, or type its name in `Network`.
2. Type the password, and your two-letter `Country` code (GB, US, DE...).
3. Click `Set`.

`Status`, at the bottom of the window, shows the address once you are
connected. The `Discs` icon for file sharing appears on the icon bar shortly
after that. WPA3-only networks are not supported. The Wi-Fi password is kept as
plain text on the stick or disk.

To give the machine a fixed address, choose `Manual` and fill in the address,
netmask, gateway and DNS.

### Keyboard layout

The layout is **UK** to begin with. Choose **Keyboard**, click the menu button
beside the `Keyboard` box, pick yours (for example `USA`), and click `Set`.

## Mouse and keys

RISC OS has no menu bar: programs' menus, including how to save and quit, come
from the **middle button** over a window or icon.

| | |
|---|---|
| Left button | Select |
| Middle button (wheel click) | Menu |
| Right button | Adjust |
| Touchpad tap: one, two, three fingers | Select, Adjust, Menu |
| Touchpad, two fingers | scroll |
| Ctrl+Break or Ctrl+Alt+Backspace | stop a hung RISC OS |

## Installing to the disk

**This erases the whole disk.** It cannot yet install beside another system.

Open a Linux root shell in either of these ways (the first time, it asks you to
choose a root password):

* open `!RiSH` (in Apps) and choose "Root shell" from its icon bar menu; or
* press F12 (or open a task window) and type `*Linux`.

Then run:

    riscos-install

It lists the disks, asks which one, has you type its name to confirm, and asks
for a name for the machine and whether to run an SSH server (if so, for the root
password to log in with). The disk it makes
starts by BIOS and by UEFI. Remove the stick and restart.

## Turning on SSH

The SSH server is off on the stick, and on an installed disk unless you said yes
to `riscos-install`. To turn it on, open `!RiSH` (in Apps), choose "Root shell"
from its icon bar menu and give the root password (the first time, you choose
it). Then:

    echo 'PermitRootLogin yes' > /etc/ssh/sshd_config.d/00-riscos.conf
    touch /etc/ssh/riscos-sshd

Restart the machine, then log in from another computer with `ssh root@<address>`
and that password. Choose a good one: anyone on the network can try it. To turn
SSH off again, `rm /etc/ssh/riscos-sshd` and restart.

## x86-64 Programs

The RISC OS desktop and most applications are ARM and run through
emulation. `HardDisc4.Demo64-x86` has instead programs that are still
built as RISC OS, but compiled to x86-64 code<sup>\*</sup> so they can run direct
on the host processor:

<sub>\* The format is actually x32, which is 64-bit code with 32-bit pointers. It should not be
confused with the `-m32` option, which builds 32-bit x86 binaries.</sub>

| Program | |
|---|---|
| !BenchX86, !BenchARM | the same benchmark built both ways |
| !NetSurf | web browser |
| !OpenTTD | OpenTTD 16.0 with OpenGFX, OpenSFX and OpenMSX |
| !Paint | RISC OS Open's Paint |

Operation should be invisible, they show up as regular RISC OS programs in Task Manager
and interact in expected ways.

Now, double-click `LinuxOn` in that folder to run the programs instead as native Linux applications - again,
they run as apparent native RISC OS programs, but if you run RiSH (Apps.!RiSH) to access the Linux shell, 
you can see them running as Linux processes in their own address space. `LinuxOff` goes back.

<p align="center">
  <img src="screenshots/linux-processes.png" alt="RiSH listing BenchX86 and Paint as Linux processes with ps x" width="70%">
</p>


## Known limits

* Some older firmware refuses Debian's Secure Boot files; turn Secure Boot off.
  Seen on a Toshiba Satellite L855, which refuses Debian's own installer too.
* Installing beside another system, or into an existing partition, is not
  supported.
* The installer can't use more than 2 TB of a disk.
* No hibernation.
* Configure's Updates has no x86-64 packages yet.
* Running x86-64 programs as Linux processes is the newer of the two ways, and
  some things may misbehave there.

## Source and licences

The image contains free and open-source software, each part under its own
licence. The licence texts are in the `LICENCES` folder on the stick's first
partition and in `HardDisc4.Documents.Licences`.

* [riscos-linux](https://github.com/radrestoration/riscos-linux): the Linux
  side, RISC OS modules, the QEMU changes, the image build and the installer
* [riscos-rolpkg](https://github.com/radrestoration/riscos-rolpkg): the RISC OS
  packages
<!--
* [riscos-crossdev](https://github.com/radrestoration/riscos-crossdev): the
  compiler and libraries
* [riscos-recipes](https://github.com/radrestoration/riscos-recipes): the
  x86-64 ports of OpenTTD, NetSurf and others
-->

## Making a release

For maintainers. Needs a `riscos-linux` checkout beside this one (or
`RISCOS_LINUX=...`) with its image built and tested, and a
[rad-tools](https://github.com/radrestoration/rad-tools) checkout
(`RAD_TOOLS=...`, which may go in `tools.cfg`).

    make zip                     # build/riscos-x86_64-usb.zip
    make check-release
    make publish TAG=v1.0.0      # DRY=1 to preview

`make zip` takes the image as built, turns off the development login (sshd at boot,
with a known root password) and zips the result. It does not rebuild the image.
Release notes are that tag's section of `CHANGELOG.md`.
