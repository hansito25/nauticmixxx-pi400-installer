#!/bin/bash
set -e
INSTALL_DIR="$HOME/.local/share/nauticmixxx"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Instalando NauticMixxx (Raspberry Pi 4/400, aarch64) en $INSTALL_DIR ..."

# Dependencias de runtime necesarias (Qt6 + libs de audio, sin herramientas de compilacion)
sudo apt-get update
sudo apt-get install -y \
  libqt6core6 libqt6gui6 libqt6widgets6 libqt6network6 libqt6sql6 libqt6svg6 \
  libqt6svgwidgets6 libqt6opengl6 libqt6printsupport6 libqt6concurrent6 \
  libqt6dbus6 libqt6qml6 libqt6core5compat6 \
  libportaudio2 libportmidi0 libshout3 libmp3lame0 libid3tag0 libmodplug1 \
  libusb-1.0-0 libhidapi-hidraw0 libfaad2 libwavpack1 libebur128-1 \
  libchromaprint1 librubberband2 libsoundtouch1 libtag1v5 liblilv-0-0 \
  libupower-glib3 libavcodec61 libavformat61 libavutil59 libswresample5 \
  libopus0 libopusfile0 libqt6keychain1

mkdir -p "$INSTALL_DIR"
cp -r "$SCRIPT_DIR/pkg/res" "$INSTALL_DIR/"
cp "$SCRIPT_DIR/pkg/mixxx" "$INSTALL_DIR/"
cp "$SCRIPT_DIR/pkg/icon.png" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/mixxx"

mkdir -p "$HOME/Desktop"
cat > "$HOME/Desktop/nauticmixxx.desktop" <<DESKTOP_EOF
[Desktop Entry]
Type=Application
Name=NauticMixxx
Comment=DJ mixing software (RX3 skin)
Exec=$INSTALL_DIR/mixxx
Icon=$INSTALL_DIR/icon.png
Terminal=false
Categories=AudioVideo;Audio;
DESKTOP_EOF
chmod +x "$HOME/Desktop/nauticmixxx.desktop"

echo "Listo. Icono creado en el escritorio. Tambien puedes correrlo con:"
echo "  $INSTALL_DIR/mixxx"
