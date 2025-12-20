# Fedora VMware Audio Fix

PipeWire defaults can cause choppy audio in VMware due to unstable ALSA
timer-based scheduling.

This setup:
- Disables ALSA timer scheduling **only for VMware VM audio**
- Increases buffer sizes safely
- Leaves system defaults untouched
- Is update-safe and minimal

Tested on **Fedora + VMware Workstation**.

## How to install

```bash
git clone git@github.com:daniel-omari/fedora-VMware-dotfiles.git
cd fedora-VMware-dotfiles
./install.sh
