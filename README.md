# NauticMixxx — Instalador para Raspberry Pi 4 / 400

Instalador precompilado de [NauticMixxx](https://github.com/nauticsoftware/NauticMixxx) (skin XDJ-RX3) para Raspberry Pi 4 / 400 (Debian Trixie, aarch64), construido siguiendo `docs/LINUX-RASPBERRY-PI.md` del proyecto original.

Evita tener que recompilar desde cero (varias horas en este hardware) cada vez que se flashea una tarjeta nueva.

## Uso

1. Descarga el `.tar.gz` de la última [Release](../../releases/latest).
2. Descomprime:
   ```bash
   tar -xzf nauticmixxx-pi400-*.tar.gz
   ```
3. Corre el instalador:
   ```bash
   ./install.sh
   ```
   Instala las dependencias de runtime necesarias (Qt6 + librerías de audio) y deja un ícono en el escritorio.

## Requisitos

- Raspberry Pi 4 o 400 (BCM2711, aarch64)
- Raspberry Pi OS 64-bit **Desktop** (Bookworm/Trixie) — no la versión Lite
- Aceleración OpenGL por hardware funcionando (verificar con `glxinfo -B`)

## Build info

- Versión: NauticMixxx 2.0.0 sobre Mixxx 2.5.6
- Compilado con los 4 fixes de [este PR](https://github.com/nauticsoftware/NauticMixxx/pull/7) (necesarios para que compile en Linux/Pi)
