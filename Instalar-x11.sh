#!/bin/bash

set -e

echo "== Instalando X11 =="

sudo apt update
sudo apt install -y xserver-xorg xinit xterm x11-apps xcursor-themes

echo "== Creando configuración de Xorg =="

sudo mkdir -p /etc/X11/xorg.conf.d

sudo tee /etc/X11/xorg.conf.d/10-vc4.conf > /dev/null <<EOF
Section "Device"
    Identifier "VC4"
    Driver "modesetting"
    Option "kmsdev" "/dev/dri/card1"
EndSection
EOF

echo "== Creando ~/.xinitrc =="

cat > "$HOME/.xinitrc" <<EOF
#!/bin/sh

# Cursor
xsetroot -cursor_name left_ptr

# Inicia una terminal
exec xterm
EOF

chmod +x "$HOME/.xinitrc"

echo
echo "========================================"
echo "Configuración terminada."
echo
echo "Para iniciar X11 ejecuta:"
echo
echo "    startx"
echo
echo "Si xterm falla, prueba:"
echo
echo "    startx /usr/bin/xclock"
echo "========================================"
