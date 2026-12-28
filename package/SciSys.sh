#!/bin/bash
# Colección SciSys para PortMaster — Smok v6 POC (BYOF)
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then controlfolder="$XDG_DATA_HOME/PortMaster"
else controlfolder="/roms/ports/PortMaster"; fi
source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls
SCRIPTDIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"
GAMEDIR=""
for d in "/${directory#/}/ports/scisys" "$SCRIPTDIR/scisys" "$SCRIPTDIR" /userdata/roms/ports/scisys /roms/ports/scisys /storage/roms/ports/scisys; do
  [ -f "$d/scisys64" ] && { GAMEDIR="$d"; break; }
  [ -f "$d/scisys/scisys64" ] && { GAMEDIR="$d/scisys"; break; }
done
[ -n "$GAMEDIR" ] || { echo "ERROR: scisys64 not found"; exit 1; }
mkdir -p "$GAMEDIR/roms" "$GAMEDIR/cfg" "$GAMEDIR/nvram" "$GAMEDIR/sta"
cd "$GAMEDIR" || exit 1
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "=== Colección SciSys PortMaster (Smok) v6 POC ==="
echo "GAMEDIR=$GAMEDIR CFW=${CFW_NAME:-?} arch=${DEVICE_ARCH:-?}"
chmod +x "$GAMEDIR/scisys64" 2>/dev/null
export SCISYS_DIR="$GAMEDIR" SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
# OJO v2: NO exportar LD_LIBRARY_PATH del paquete: en v1 el SDL2 de Ubuntu
# empaquetado rompía gptokeyb y el runtime LÖVE (libX11.so.6 ausente en Knulli)
# y el menú ni arrancaba. Las libs del paquete solo van para MAME, abajo.
unset LD_LIBRARY_PATH
echo "roms:"; ls -l "$GAMEDIR/roms" 2>/dev/null
# v4: autoinstall instala encima sin borrar ficheros viejos. En la consola
# quedaron libs de la v1 en libs.aarch64 (SDL2 de Ubuntu -> libX11,
# ausente en Knulli) y MAME las cargaba primero: exit 127 y vuelta al menú.
# Las libs buenas van en libs.v6 y las viejas conocidas se retiran.
# v6: carpeta nueva otra vez para que ningun residuo v1-v5 entre en la ruta.
for stale in libSDL2-2.0.so.0 libasound.so.2 libasyncns.so.0 libdecor-0.so.0 libFLAC.so.8 libmpg123.so.0 libogg.so.0 libopus.so.0 libpulse.so.0 libpulsecommon-15.99.so libsndfile.so.1 libvorbis.so.0 libvorbisenc.so.2 libwayland-client.so.0 libwayland-cursor.so.0 libwayland-egl.so.1 libxkbcommon.so.0 libXss.so.1; do
  rm -f "$GAMEDIR/libs.aarch64/$stale"
done
echo "libs paquete v6:"; ls "$GAMEDIR/libs.v6" 2>/dev/null
# Residuo de cfg invalido de intentos fallidos: MAME lo rechaza al arrancar.
for cfg in "$GAMEDIR"/cfg/*.cfg; do
  [ -f "$cfg" ] || continue
  head -c 5 "$cfg" | grep -q '<?xml' || { echo "retirando cfg invalido: $cfg"; rm -f "$cfg"; }
done
source "$controlfolder/runtimes/love_11.5/love.txt" 2>/dev/null
while true; do
  rm -f "$GAMEDIR/choice.txt"
  if [ -n "$LOVE_RUN" ]; then
    # v3: menú con mando raw directo (A=4), sin gptokeyb: mezclar capas
    # hacía que solo respondiera la cruceta. Select+Start sale en el menú.
    pm_platform_helper "$LOVE_BINARY" 2>/dev/null
    $LOVE_RUN "$GAMEDIR/menu"
  else
    echo "electrio" > "$GAMEDIR/choice.txt"
  fi
  CHOICE=$(cat "$GAMEDIR/choice.txt" 2>/dev/null)
  echo "choice=$CHOICE"
  [ "$CHOICE" = "exit" ] || [ -z "$CHOICE" ] && break
  # gptokeyb: cursor ratón + teclas del aparato
  # v5: gptokeyb necesita el nombre del binario para que Select+Start
  # lo mate al instante; sin el, el combo no tenia objetivo y tardaba.
  $GPTOKEYB "scisys64" -c "$GAMEDIR/scisys.gptk" & GPTK_PID=$!
  pm_platform_helper "$GAMEDIR/scisys64" 2>/dev/null
  LD_LIBRARY_PATH="$GAMEDIR/libs.v6" "$GAMEDIR/scisys64" "$CHOICE" -rompath "$GAMEDIR/roms" -cfg_directory "$GAMEDIR/cfg" \
    -nvram_directory "$GAMEDIR/nvram" -state_directory "$GAMEDIR/sta" \
    -artpath "$GAMEDIR/artwork" -video soft -window -resolution 640x480 \
    -mouse -mouse_device mouse -ui_mouse -skip_gameinfo -noautosave -sound sdl
  MAME_EXIT=$?
  echo "mame exited $MAME_EXIT"
  if [ "$MAME_EXIT" -ne 0 ]; then echo "ERROR MAME exit=$MAME_EXIT choice=$CHOICE (ver log arriba)"; fi
  kill $GPTK_PID 2>/dev/null; wait $GPTK_PID 2>/dev/null
done
pm_finish
