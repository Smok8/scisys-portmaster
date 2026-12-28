# Colección SciSys a PortMaster — cómo se ha hecho (POC v1, 2026-12-27)

## Qué es
Electronic Trio (1985, ajedrez/damas/tres en raya), Kasparov Mk 12 (1986)
y Chess Companion (1982), ordenadores dedicados SciSys/Heuristic Software,
emulados con MAME 0.289 recortado. BYOF: sin ROMs en el paquete.

## Compilación
- Oracle ARM aarch64, clon sparse `--filter=blob:none` de mamedev/mame
  tag mame0289 (555 MB→1 GB con 3rdparty), sysroot propio con debs
  extraídos (SDL2, fontconfig, X11, xcb, wayland, GL) sin instalar.
- `make SUBTARGET=scisys SOURCES=src/mame/saitek/electrio.cpp,src/mame/saitek/companion.cpp OPTIMIZE=1 NOWERROR=1 NO_OPENGL=1`
  (electrio.cpp trae también mk12 y familia). OPTIMIZE=1: con O3 los
  templates emumem tardaban demasiado en 2 núcleos; la emulación es
  de ~600 kHz, sobra.
- Fallos: sparse sin regtests/3rdparty; bgfx pedía GL/X11/xcb pese a
  NO_OPENGL; un proceso AstroMenace de pruebas llevaba 25 h comiendo
  un núcleo y se mató.
- Parche: companion Play acepta también tecla P (unifica con Trio/Mk12).

## Mando y panel
- Panel original MAME (layout CC0) tal cual, escalado a 640×480,
  vídeo software SDL, ratón activado: el tablero sensorial se pulsa
  con clic como en escritorio.
- gptokeyb: stick/cruceta = cursor, A físico = clic, B físico = Ctrl
  (retirar capturada en damas), X = New Game, Y = Level, R1 = Play,
  L1 = Take Back, L2 = Multi-Move, Start = menú MAME, Select+Start salir.
  Ojo: gptokeyb nombra por posición (a=sur/B, b=este/A, x=oeste/Y, y=norte/X).
- Menú colección LÖVE: lista 3 modelos, marca ROM presente, lanza MAME
  y vuelve al menú al salir.

## ROMs
Solo prueba privada en el Oracle (carpeta privada en el servidor de compilación),
nunca en zip/repo. Guía BYOF con nombres y SHA1 en GUIA-ROM.md.

## Resultado v1
- Binario scisys64 stripped 44 MB (64 MB sin strip), 6 drivers
  (electrio, mk12, compan + kpchess, kpplus, pcheckers de la familia).
- ROMs de el usuario verificadas: electrio/mk12/compan «is good»;
  arranque SDL dummy 3 s al 100% en los 3, captura electrio con
  piezas SVG (artwork/chess incluido en el paquete).
- Zip 14.006.368 bytes, MD5 8757123915e997dfaa3f01ef45ca42c3,
  SHA-256 84bf39cb0cdcf0d073a51903df93fbfbb16f61d1e051ef3954ca81d06933c772,
  validador OK, sin ROMs dentro. Bot privado 398/399/400.
- Pendiente hardware: cursor/clic gptokeyb, menú LÖVE, audio Knulli, ROCKNIX.

## v2 (2026-12-27): no arrancaba en Knulli
- Log de el usuario (bot 401): gptokeyb y love.aarch64 morían con
  `libX11.so.6: cannot open shared object file`, choice vacío.
- Causa exacta: el lanzador v1 exportaba LD_LIBRARY_PATH con el
  SDL2 de Ubuntu empaquetado (que necesita libX11/Xext/Xcursor…,
  ausentes en Knulli), así que gptokeyb y el menú LÖVE cargaban
  ese SDL2 y morían antes de elegir modelo. Además el propio
  MAME v1 necesitaba libX11/libXext/libxcb/libpulse no incluidos:
  tampoco habría arrancado. En Oracle no se vio porque el sysroot
  resolvía todo.
- Arreglo: MAME recompilado NO_X11=1 NO_USE_XINPUT=1
  NO_USE_PULSEAUDIO=1 REGENIE=1 (borrando objetos osd_sdl viejos,
  make no detecta el cambio de defines), sin -lX11/-lpulse forzados.
  DT_NEEDED final: SDL2, SDL2_ttf, fontconfig, asound, EGL + base.
  SDL2/asound/EGL del sistema Knulli; paquete solo lleva cierre
  SDL2_ttf/fontconfig (freetype, harfbuzz, glib, fribidi, graphite,
  pcre/pcre2, ffi, expat, uuid, png16, brotli), verificado por
  cierre readelf recursivo sin faltantes fuera de la allowlist.
- Lanzador v2: no exporta LD_LIBRARY_PATH (unset), libs del paquete
  solo en la invocación de MAME; log con roms y libs.
- Prueba Oracle entorno limpio (env -i, LD solo paquete + SDL de
  prueba): electrio con ROM privada 99,99% 3 s. Validador OK.
- Zip v2 13.674.008 bytes, MD5 90f51677c1686df22e912b993ebf1bab,
  SHA-256 2df70a6994a8f045f0a2f6a4264db5c13ba56fb0135cb0bea5b00862e86f7d33,
  sin ROMs. Bot privado captura 403, zip 404.
- Pendiente hardware: menú, cursor/clic, audio, ROCKNIX.

## v3 (2026-12-27): solo funcionaba la cruceta en el menú
- Log de el usuario (bot 405): menú arranca, ROMs presentes, log se
  queda en el menú sin choice: no podía elegir modelo.
- Causa: el menú LÖVE buscaba A/B en índices raw 1/2; la tabla
  probada en RG40XX H es A=4 B=5 (Damas/Ajedrez HeyPuter, Cavern).
  La cruceta iba por hat y era lo único que respondía. Además el
  menú corría gptokeyb (LOVE_GPTK) mezclando capas.
- Arreglo: menú con tabla raw probada, joystickpressed A/Start
  elige, cruceta y stick izquierdo navegan, Select+Start sale,
  log de joystick y botones; lanzador sin gptokeyb en el menú
  (gptokeyb solo en partida MAME, cursor+teclas como en v2).
- Regresión mando falso: 5 PASS (cruceta+A elige mk12, stick+Start
  elige compan, B no elige, Select+Start exit). Validador OK.
- Zip v3 13.692.676 bytes, MD5 0fa825ce31951da1b5f70bd347d012c6,
  SHA-256 04959e2f875594df1101ff01be80b0b45355b46907a39d8f3da4b855f2baad06,
  sin ROMs. Pendiente hardware: elegir modelo, cursor/clic en
  partida, teclas del aparato, audio, ROCKNIX.

## v4 (2026-12-27): elegía modelo pero MAME moría libX11
- Log de el usuario (bot 408): menú OK, button=4, choice=electrio/mk12/
  compan, pero scisys64 exit 127 `libX11.so.6` y vuelta al menú.
- Causa exacta: autoinstall instala encima sin borrar ficheros viejos;
  en su consola quedaron las libs de la v1 en scisys/libs.aarch64
  (SDL2 de Ubuntu que necesita libX11). El lanzador v2/v3 ponía esa
  carpeta en LD_LIBRARY_PATH para MAME, así que cargaba el SDL2 viejo
  antes que el del sistema Knulli. El binario v3 no pide X11 directo.
- Arreglo v4: libs buenas en carpeta nueva scisys/libs.v4 (única en
  LD_LIBRARY_PATH de MAME) y el lanzador retira las libs v1 conocidas
  de libs.aarch64. Cierre readelf sin X11/xcb/pulse; externas solo
  SDL2/asound/EGL/z/base del sistema.
- Prueba Oracle simulando su consola: v1 instalada + ROMs privadas +
  v4 encima (las libs viejas quedan, reproducido), limpieza v4 y
  MAME entorno limpio electrio 3 s al 100,01%, exit 0.
- Zip v4 13.692.875 bytes, MD5 a3ca6eeff6a1e948163545e2cc853b2b,
  SHA-256 bf45295873281dcdfde8b21295ffb9f762b0c53af492ca8e1b5c4a5b80f5cec7,
  validador OK, sin ROMs. Pendiente hardware: cursor/clic, audio, ROCKNIX.

## v5 (2026-12-27): opción MAME inválida y salida lenta
- Log de el usuario (bot 411): menú OK, choice electrio/mk12/compan, pero
  MAME exit 6 `Error: unknown option: -nomouse_device` en los 3 modelos.
- Causa exacta: el lanzador pasaba `-nomouse_device keyboard`, sintaxis
  inexistente en MAME 0.289. La correcta es `-mouse_device mouse`
  (verificado contra `-showusage` del propio binario) + `-ui_mouse`.
- Salida Select+Start lenta: tres causas. En el menú, Start también
  elegía modelo, así que si llegaba antes que Select lanzaba el juego;
  en partida gptokeyb se lanzaba sin nombre de binario, sin objetivo
  para el combo de matar, y Select mapeaba Esc (modo UI de MAME);
  y el lanzador dormía 2 s tras cualquier error antes de volver.
- Arreglo v5: opción corregida; libs en carpeta nueva libs.v5;
  menú con combo por sondeo isDown (sale en cualquier orden) y Start
  ya no elige (solo A); gptokeyb `"scisys64"` con back/guide sin tecla
  y secciones [config]/[controls]; sin sleep; cfg inválido residual
  retirado al arrancar.
- Pruebas: simulación consola Oracle con overlay v1+v2+v4+v5, ROMs
  privadas y residuos (libs.aarch64/libs.v4/cfg inválido): flujo
  menú->choice=electrio->MAME vivo sin unknown option; comando exacto
  con -seconds_to_run 3: Average speed 99,99%, exit 0. Menú harness
  Lua 4 PASS (Start solo no elige, combo en ambos órdenes, A elige).
  Validador OK, sin ROMs.
- Zip v5 13.693.368 bytes, MD5 f431b16685d8b848987fdb3764aea12b,
  SHA-256 df0f87df47a931239c6bb52c03d9d3402f4ed8c900f6fef2606d38f03747716f.
- Pendiente hardware: entrar a Trio, cursor/clic, salida inmediata,
  audio Knulli, ROCKNIX.

## v6 (2026-12-28): colección completa SciSys de MDK
- el usuario dejó en el bot (mensaje 420) descargar todos para uso personal
  desde el catálogo MDK SciSys/Heuristic, que aparezcan y se lancen en
  el menú y quitar del menú la frase «BYOF: aporta tus ROMs».
- Alcance aplicado: los 19 sets SciSys del catálogo MDK 0.289 más
  Pocket Checkers ya compilado = 20 entradas en menú. El paquete sigue
  BYOF sin ROMs; no se descargaron ni incluyeron ROMs nuevas. el usuario
  aporta/copia sus sets en `ports/scisys/roms/`.
- Drivers añadidos a la compilación recortada: leonardo.cpp,
  stratos.cpp, turbo16k.cpp, turbos24k.cpp, prschess.cpp, schess.cpp y
  superstar.cpp, además de electrio.cpp y companion.cpp. MAME lista 27
  drivers de máquina (incluye extras Saitek/Tandy no mostrados).
- Menú LÖVE con scroll de 8 filas, L1/R1 página, marcador ROM presente
  y subtítulo sin la frase BYOF. Paneles internos originales MAME de
  cada driver escalados a 640x480; cursor+A pulsa tablero y teclas.
- Pruebas Oracle: binario stripped 48 MB; -listfull confirma los 20;
  verify+arranque SDL dummy 2 s al ~100% en electrio, mk12, compan,
  kpchess y kpplus con ROMs privadas ya aportadas/reutilizadas. Los
  otros 15 sets verifican como no encontrados sin su ROM, pendientes
  de prueba con los archivos de el usuario y en RG40XX H.
- Zip v6 15 MB aprox., MD5 caea6ad3db6860f76252dd87044a36b0,
  SHA-256 b92cf6189f0b95b999c682410a50a8eb57ec7cb10492efcd7dddedd9c561dcb9,
  validador OK, sin ROMs ni «mise» en nombre/contenido.

## Verificación de los 20 sets y publicación v6 (2026-12-28)
- Con los sets aportados por el usuario para prueba privada, los 20
  verifican «romset is good» y arrancan 2 s a ~100% en SDL dummy con el
  binario v6, incluidos los 15 que faltaban. Ninguna ROM entra en zip,
  canal ni repo: el paquete publicado sigue BYOF sin ROMs.
- En hardware RG40XX H/Knulli están confirmadas Trio, Mk 12 y Chess
  Companion, con la misma sensación que el aparato original. Paneles y
  teclas del resto y ROCKNIX quedan por repasar en consola.
- Publicación: canal @smok008 y repo Smok8/scisys-portmaster, release v6
  con el zip sin ROMs, guía e instrucciones. MAME es GPL-2.0+; el menú y
  el lanzador son trabajo propio del port.
- Zip publicado saneado: comentario del lanzador sin nombres personales,
  mismo binario probado; MD5 `caea6ad3db6860f76252dd87044a36b0`.
