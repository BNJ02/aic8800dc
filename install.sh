#!/bin/bash
# Wi-Fi TP-Link Archer TX1U Nano (AIC8800DC). Usage: sudo ./install.sh
set -e
cd "$(dirname "$0")"
apt-get install -y build-essential dkms linux-headers-$(uname -r)
cp -r fw/aic8800DC /lib/firmware/
cp aic.rules /lib/udev/rules.d/
dkms remove aic8800dc/1.0 --all 2>/dev/null || true
dkms install .
modprobe aic8800_fdrv && exit 0
# Refused by Secure Boot: enroll the signing key (MOK) once.
echo ">>> Secure Boot : choisis un mot de passe (8 caractères ou plus), redemandé une seule fois au redémarrage."
mokutil --import /var/lib/shim-signed/mok/MOK.der
echo ">>> Redémarre : écran bleu → Enroll MOK → Continue → Yes → mot de passe → Reboot."
