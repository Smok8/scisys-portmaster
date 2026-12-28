# ♟️ Colección SciSys para PortMaster (BYOF)

[![Descargar v6](https://img.shields.io/badge/Descargar-v6-blue)](https://github.com/Smok8/scisys-portmaster/releases/download/v6/scisys-portmaster-v6.zip)

| Portada | Electronic Trio | La Trio original y la consolita |
|---|---|---|
| [![Portada](screenshots/cover.png)](screenshots/cover.png) | [![Electronic Trio](screenshots/electrio.png)](screenshots/electrio.png) | [![La Electronic Trio original junto a la consolita con la colección](screenshots/trio-original.jpg)](screenshots/trio-original.jpg) |

Veinte ordenadores dedicados SciSys de los años 80 en la consolita:
Sensor Chess, Chess Companion, President Chess, Superstar 28K, Electronic
Trio, Kasparov Pocket Chess, Turbostar 432, Kasparov Companion III,
Kasparov Leonardo, Kasparov Mk 12, Kasparov Pocket Plus, Kasparov Turbo
16K, Kasparov Turbo S-24K, Kasparov Stratos y Pocket Checkers, con sus
variantes de set.

De pequeño tuve un SciSys Electronic Trio y todavía lo conservo. Para ver
el aparato de verdad, este artículo de Retro Ordenadores Orty lo cuenta
con fotos:
https://retroordenadoresorty.blogspot.com/2022/11/scisys-electronic-trio-ajedrez-damas-y.html

No es un motor moderno disfrazado: un MAME 0.289 recortado solo con los
drivers SciSys necesarios, un menú de colección para PortMaster y cada
modelo con su panel original, sus LEDs, sus niveles y su fuerza de la
época. Se pulsa el tablero sensorial como en el aparato de verdad y la
máquina responde marcando su jugada con los LEDs. En la Trio están sus
tres juegos: ajedrez, damas y tres en raya.

🎬 Vídeo de la Electronic Trio: https://youtu.be/35ZyCMIJE4Q

## ✅ Estado

- Electronic Trio, Kasparov Mk 12 y Chess Companion confirmadas en
  **RG40XX H / Knulli**.
- Los veinte sets verifican y arrancan en pruebas; paneles y teclas del
  resto quedan por repasar en consola.
- ⚠️ ROCKNIX sin probar todavía.
- **BYOF:** el paquete no incluye ROMs. Cada usuario aporta los volcados
  de sus aparatos.

## 📥 Instalación

1. Descarga [`scisys-portmaster-v6.zip`](https://github.com/Smok8/scisys-portmaster/releases/download/v6/scisys-portmaster-v6.zip),
   cópialo en `ports/autoinstall`, abre PortMaster y se instala solo.
2. Copia tus ROMs en `ports/scisys/roms/` con el nombre exacto de cada
   set, según [GUIA-ROM.md](GUIA-ROM.md).
3. El menú marca con ● los modelos presentes.

MD5: `caea6ad3db6860f76252dd87044a36b0`
SHA-256: `b92cf6189f0b95b999c682410a50a8eb57ec7cb10492efcd7dddedd9c561dcb9`

## 🎮 Controles

**Menú de la colección:** cruceta o stick para elegir modelo, **L1/R1**
para cambiar de página, **A** para arrancar, **Select+Start** para salir.

**Dentro de cada aparato:** cursor con stick o cruceta y **A** para pulsar
casilla o tecla del panel, primero origen y luego destino. Los LEDs
marcan la jugada de la máquina.

- **X**: New Game —en la Trio cambia ajedrez → damas → tres en raya;
  cambia también la vista con Start → Video Options—
- **Y**: Level · **R1**: Play · **L1**: Take Back · **L2**: Multi-Move
- En damas, la ficha capturada se retira a mano con **B+A**
- **Start**: menú de MAME · **Select+Start**: volver a la colección

Instrucciones detalladas en [COMO-SE-JUEGA.md](COMO-SE-JUEGA.md).

## 🔧 Cómo se ha hecho

Compilación recortada de MAME, fallos por versión, controles, pruebas y
qué queda sin probar, en [COMO-SE-HIZO.md](COMO-SE-HIZO.md). El código del
menú y el lanzador está en [`package/`](package/).

## 📜 Licencias

MAME es GPL-2.0+. Las ROMs de los aparatos no se incluyen ni se
distribuyen: son de sus respectivos titulares y cada usuario aporta las
suyas. SciSys y Kasparov son marcas de sus propietarios; proyecto de
preservación sin afiliación.
