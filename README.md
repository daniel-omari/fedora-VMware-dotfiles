Fedora VMware audio fix

PipeWire defaults cause choppy audio in VMware due to unstable ALSA timer scheduling.
This setup disables tsched only for VM ALSA nodes and increases buffer sizes safely.

Tested on Fedora + VMware Workstation.

How to run:
On a fresh fedora install:

"
mkdir -p ~/.config/pipewire/pipewire.conf.d
mkdir -p ~/.config/wireplumber/wireplumber.conf.d

cp dotfiles/pipewire/pipewire.conf.d/99-vmware.conf \
   ~/.config/pipewire/pipewire.conf.d/

cp dotfiles/wireplumber/wireplumber.conf.d/50-vmware-alsa.conf \
   ~/.config/wireplumber/wireplumber.conf.d/

systemctl --user restart wireplumber pipewire pipewire-pulse
"
