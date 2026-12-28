# Colección SciSys para PortMaster — cómo se juega

## Qué es esto

Una colección para PortMaster de veinte ordenadores dedicados SciSys de
los años 80, emulados con un MAME 0.289 recortado que solo lleva los
drivers necesarios. La Electronic Trio (1985) es el modelo que tuve de
pequeño y aún conservo; a su alrededor han acabado reunidos Sensor Chess,
Chess Companion, President Chess, Superstar 28K, Pocket Chess, Turbostar
432, Companion III, Leonardo, Mk 12, Pocket Plus, Turbo 16K, Turbo S-24K,
Stratos y Pocket Checkers, con sus variantes de set.

No es un ajedrez moderno: es cada aparato tal cual era, con su panel
original, sus LEDs, sus niveles y su motor histórico. La Trio, además,
lleva ajedrez, damas y tres en raya.

El paquete **no incluye ROMs** (BYOF): cada usuario aporta los volcados de
sus aparatos. Trio, Mk 12 y Chess Companion están confirmadas en
RG40XX H/Knulli; los veinte sets verifican y arrancan en pruebas, y
ROCKNIX está sin probar.

Para ver la Trio de verdad:
https://retroordenadoresorty.blogspot.com/2022/11/scisys-electronic-trio-ajedrez-damas-y.html

## Instalación

1. Copia `scisys-portmaster-v6.zip` en `ports/autoinstall` de la SD.
2. Abre PortMaster y deja que se instale.
3. Copia tus ROMs en `ports/scisys/roms/` con el nombre exacto de cada
   set, según `GUIA-ROM.md` (los veinte sets, archivos internos y SHA1).
4. El menú marca con ● los modelos presentes. Sin la ROM de un modelo,
   ese modelo no arrancará; los demás seguirán funcionando.

## Compatibles de esta versión (v6)

Los veinte sets del menú: `schess`, `compan`, `prschess`, `sstar28k`,
`electrio`, `kpchess`, `tstar432`, `tstar432a`, `tstar432b`, `compan3`,
`leonardob`, `leonardoa`, `leonardo`, `mk12`, `kpplus`, `turbo16k`,
`turbos24k`, `stratos`, `stratosa` y `pcheckers`. Nombres de zip,
archivos internos y SHA1 en `GUIA-ROM.md`.

## El menú de la colección

Al abrir SciSys en PortMaster aparece un menú con los veinte modelos,
marcando cuáles tienen ROM presente.

- **Cruceta o stick izquierdo**: elegir modelo.
- **L1/R1**: cambiar de página.
- **A**: arrancar el modelo elegido.
- **Select+Start**: salir de la colección.

Al salir de un modelo vuelves a este menú, para cambiar de aparato sin
salir a PortMaster.

## Controles dentro de cada aparato

El panel que se ve es el original del aparato, escalado a 640×480, con
tablero, piezas, LEDs y teclas. Se juega pulsando el tablero sensorial,
como en el aparato de verdad:

- **Stick izquierdo / cruceta**: mover el cursor sobre el tablero.
- **A**: pulsar casilla. Primero la de origen y luego la de destino.
- **B (mantener) + A**: retirar una ficha capturada en damas, o forzar
  una pieza en modo de configuración.
- **X**: **New Game** — partida nueva. En la Trio, además cambia de
  juego (ver abajo).
- **Y**: **Level** — cambiar el nivel de dificultad.
- **R1**: **Play** — la máquina juega ahora / cambia de bando.
- **L1**: **Take Back** — deshacer la última jugada.
- **L2**: **Multi-Move** — jugar tú por los dos lados o preparar una
  posición.
- **R2**: tecla de pieza siguiente, para configurar una posición.
- **Start**: menú de MAME (vistas del panel, opciones de vídeo, etc.).
- **Select+Start**: salir del modelo y volver al menú de la colección.

## Cómo se mueve: los LEDs mandan

Estos aparatos no tienen pantalla: se comunican con LEDs en los bordes
del tablero.

1. Pulsa con **A** la casilla de la pieza que quieres mover. El aparato
   la registra.
2. Pulsa con **A** la casilla de destino. La máquina piensa.
3. Cuando responde, los LEDs marcan su jugada: primero la casilla de
   origen y luego la de destino. Mueve la pieza física —en pantalla,
   la pieza dibujada— a esa casilla y confirma pulsándola con **A** si
   el aparato lo pide.

Si pulsas una casilla que no vale, el aparato simplemente no acepta la
jugada: prueba de nuevo con origen y destino correctos. Y si te pierdes,
**L1 (Take Back)** deshace y **X (New Game)** empieza de cero.

## Electronic Trio: cambiar de juego

La Trio lleva tres juegos: **ajedrez, damas y tres en raya**.

- Cada pulsación de **X (New Game)** cambia de juego en ciclo:
  ajedrez → damas → tres en raya → ajedrez…
- Ojo: el panel dibujado no cambia solo. Hay que elegir la vista que
  coincide con el juego: **Start** abre el menú de MAME, entra en
  **Video Options** y elige la vista **Chess**, **Checkers** o
  **Tic-Tac-Toe** según toque.

### Ajedrez en la Trio
Como en cualquier SciSys: origen y destino con **A**, LEDs para la
respuesta, **Y** para el nivel, **R1** si quieres que la máquina lleve
las blancas o juegue por ti un turno, **L1** para deshacer.

### Damas en la Trio
Igual, pulsando origen y destino. Detalle importante del aparato
original: **la ficha capturada se retira a mano**. Cuando captures,
mantén **B** y pulsa **A** sobre la ficha capturada para retirarla del
tablero. Si hay salto múltiple, sigue pulsando los destinos en orden.

### Tres en raya en la Trio
Cambia a la vista Tic-Tac-Toe y pulsa con **A** la casilla donde quieres
poner tu ficha. La máquina responde marcando la suya. Partidas de un
minuto, perfectas para enseñar el aparato.

## Kasparov Mk 12 y Chess Companion

Los dos son solo ajedrez, así que no hay cambio de juego ni de vista:
**X** empieza partida nueva y el resto de teclas funcionan igual que en
la Trio. La diferencia es el motor y la época: el Companion (1982) es
el más flojo y rápido; el Mk 12 (1986) ya aprieta más. Probar el mismo
final contra los tres es parte del museo.

## Niveles, Play, Take Back y Multi-Move

- **Y (Level)**: recorre los niveles del aparato. Los niveles bajos
  responden casi al instante y juegan flojo; los altos piensan más
  tiempo. En estos aparatos el nivel también puede cambiar el tiempo
  de reflexión, así que paciencia si tarda: está pensando como en 1985.
- **R1 (Play)**: fuerza a la máquina a jugar ya, o le da el turno si
  quieres llevar las negras o ver cómo se defiende sola.
- **L1 (Take Back)**: deshace jugadas, una a una. Ideal para repetir un
  final sin empezar de cero.
- **L2 (Multi-Move)**: modo para mover tú por ambos bandos o colocar
  una posición concreta, combinado con **R2** para elegir pieza y
  **B+A** para forzarla en una casilla. Al terminar, **R1 (Play)** para
  que la máquina siga desde ahí.

## Consejos

- Empieza por la Trio en ajedrez con nivel bajo para cogerle el aire a
  los LEDs; luego sube el nivel con **Y**.
- Si una jugada no entra, casi siempre es origen/destino al revés o una
  capturada sin retirar en damas. Revisa los LEDs antes de pulsar.
- **Select+Start** sale al menú de la colección; desde ahí puedes
  cambiar de modelo o salir del todo con otro Select+Start.
- El paquete es BYOF y no incluye ROMs; aporta los volcados de tus
  aparatos con los nombres exactos de la guía.

¡A disfrutar de los aparatos de entonces, tal como eran! ♟️
