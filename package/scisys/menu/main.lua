-- Colección SciSys — menú (Smok) v6
-- Índices raw probados RG40XX H: A=4 B=5 Y=6 X=7 L1=8 R1=9 Select=10 Start=11.
local BTN = { A = 4, B = 5, Y = 6, X = 7, L1 = 8, R1 = 9, SELECT = 10, START = 11 }
local models = {
  { id = "schess", name = "Sensor Chess (1981)", desc = "Ajedrez", rom = "roms/schess.zip" },
  { id = "compan", name = "Chess Companion (1982)", desc = "Ajedrez", rom = "roms/compan.zip" },
  { id = "prschess", name = "President Chess (1982)", desc = "Ajedrez", rom = "roms/prschess.zip" },
  { id = "sstar28k", name = "Superstar 28K (1983)", desc = "Ajedrez", rom = "roms/sstar28k.zip" },
  { id = "electrio", name = "Electronic Trio (1985)", desc = "Ajedrez · Damas · Tres en raya", rom = "roms/electrio.zip" },
  { id = "kpchess", name = "Kasparov Pocket Chess (1985)", desc = "Ajedrez de bolsillo", rom = "roms/kpchess.zip" },
  { id = "tstar432", name = "Turbostar 432 · set 1 (1985)", desc = "Ajedrez", rom = "roms/tstar432.zip" },
  { id = "tstar432a", name = "Turbostar 432 · set 2 (1985)", desc = "Ajedrez", rom = "roms/tstar432a.zip" },
  { id = "tstar432b", name = "Turbostar 432 · set 3 (1985)", desc = "Ajedrez", rom = "roms/tstar432b.zip" },
  { id = "compan3", name = "Kasparov Companion III (1986)", desc = "Ajedrez", rom = "roms/compan3.zip" },
  { id = "leonardob", name = "Kasparov Leonardo v1.0 (1986)", desc = "Ajedrez", rom = "roms/leonardob.zip" },
  { id = "leonardoa", name = "Kasparov Leonardo v1.2 (1986)", desc = "Ajedrez", rom = "roms/leonardoa.zip" },
  { id = "leonardo", name = "Kasparov Leonardo v1.4 (1986)", desc = "Ajedrez", rom = "roms/leonardo.zip" },
  { id = "mk12", name = "Kasparov Mk 12 (1986)", desc = "Ajedrez", rom = "roms/mk12.zip" },
  { id = "kpplus", name = "Kasparov Pocket Plus (1986)", desc = "Ajedrez de bolsillo", rom = "roms/kpplus.zip" },
  { id = "turbo16k", name = "Kasparov Turbo 16K (1986)", desc = "Ajedrez", rom = "roms/turbo16k.zip" },
  { id = "turbos24k", name = "Kasparov Turbo S-24K (1986)", desc = "Ajedrez", rom = "roms/turbos24k.zip" },
  { id = "stratos", name = "Kasparov Stratos · set 1 (1987)", desc = "Ajedrez", rom = "roms/stratos.zip" },
  { id = "stratosa", name = "Kasparov Stratos · set 2 (1987)", desc = "Ajedrez", rom = "roms/stratosa.zip" },
  { id = "pcheckers", name = "Pocket Checkers (1988)", desc = "Damas de bolsillo", rom = "roms/pcheckers.zip" },
}
local sel, top = 1, 1
local base = os.getenv("SCISYS_DIR") or "."
local function has(p) local f = io.open(base .. "/" .. p, "rb"); if f then f:close(); return true end return false end
for _, m in ipairs(models) do m.present = has(m.rom) end
local font, small, big, selectHeld = nil, nil, nil, false
local hatPrev, axisPrevY = "c", 0
function love.load()
  love.window.setMode(640, 480, { fullscreen = true })
  font = love.graphics.newFont(23); small = love.graphics.newFont(17); big = love.graphics.newFont(36)
  love.mouse.setVisible(false)
  for _, j in ipairs(love.joystick.getJoysticks()) do print("[menu] joystick:", j:getName(), "buttons=" .. j:getButtonCount()) end
  io.stdout:flush()
end
local function writeChoice(c)
  local f = io.open(base .. "/choice.txt", "w"); if f then f:write(c); f:close() end
  print("[menu] choice=" .. c); io.stdout:flush(); love.event.quit()
end
local function choose() writeChoice(models[sel].id) end
local function move(d)
  sel = ((sel - 1 + d) % #models) + 1
  if sel < top then top = sel end
  if sel > top + 7 then top = sel - 7 end
  if d > 0 and sel == 1 then top = 1 end
  if d < 0 and sel == #models then top = #models - 7 end
end
function love.keypressed(k)
  if k == "up" then move(-1) elseif k == "down" then move(1)
  elseif k == "pageup" then move(-8) elseif k == "pagedown" then move(8)
  elseif k == "return" or k == "space" then choose()
  elseif k == "escape" then writeChoice("exit") end
end
function love.joystickpressed(j, button)
  print("[menu] button=" .. button); io.stdout:flush()
  if button == BTN.SELECT then selectHeld = true end
  if button == BTN.START and selectHeld then writeChoice("exit"); return end
  if button == BTN.A then choose()
  elseif button == BTN.L1 then move(-8)
  elseif button == BTN.R1 then move(8) end
end
function love.joystickreleased(j, button) if button == BTN.SELECT then selectHeld = false end end
function love.update()
  for _, j in ipairs(love.joystick.getJoysticks()) do
    if j:isDown(BTN.SELECT) and j:isDown(BTN.START) then writeChoice("exit"); return end
    local hat = (j:getHatCount() or 0) > 0 and j:getHat(1) or "c"
    if (hat == "u" or hat == "lu" or hat == "ru") and hatPrev == "c" then move(-1) end
    if (hat == "d" or hat == "ld" or hat == "rd") and hatPrev == "c" then move(1) end
    hatPrev = hat
    local ay = j:getAxis(2) or 0
    if ay > 0.6 and axisPrevY <= 0.6 then move(1) end
    if ay < -0.6 and axisPrevY >= -0.6 then move(-1) end
    axisPrevY = ay
  end
end
function love.draw()
  love.graphics.clear(0.09, 0.10, 0.15)
  love.graphics.setFont(big); love.graphics.setColor(1, 0.82, 0.35)
  love.graphics.print("Colección SciSys", 40, 22)
  love.graphics.setFont(small); love.graphics.setColor(0.85, 0.87, 0.92)
  love.graphics.print("Ordenadores de ajedrez dedicados · 20 modelos", 40, 68)
  for row = 0, 7 do
    local i = top + row; local m = models[i]; if not m then break end
    local y = 98 + row * 40
    if i == sel then love.graphics.setColor(0.20, 0.24, 0.38); love.graphics.rectangle("fill", 30, y - 4, 580, 36, 8, 8) end
    love.graphics.setFont(font); love.graphics.setColor(1, 1, 1)
    love.graphics.print((i == sel and "▶ " or "   ") .. m.name, 42, y)
    love.graphics.setFont(small); love.graphics.setColor(m.present and {0.55,0.95,0.65} or {0.95,0.65,0.55})
    love.graphics.print(m.present and "●" or "○", 585, y + 3)
  end
  love.graphics.setFont(small); love.graphics.setColor(0.78, 0.80, 0.87)
  love.graphics.print(models[sel].desc .. "   ·   " .. sel .. "/" .. #models, 42, 424)
  love.graphics.setColor(0.9, 0.9, 0.9)
  love.graphics.print("Cruceta/stick: elegir   L1/R1: página   A: jugar   Select+Start: salir", 40, 448)
end
