local songKey = 'peace'

local CFG = {
    bpm            = nil,
    timeOffset     = 0,
    mode           = 'auto',
    enable3D       = true,
    originalLayout = true,
    skipOnEasy     = false,
    shaderMargin   = 300,
    shaderFar      = 800,
    keepStartStrums = false,
}

local SPEC = {
[0] = {
[39300]=1,[39825]=1,[42225]=1,[42525]=1,[48750]=1,[51300]=1,[51900]=1,[52500]=1,[96000]=3,[96600]=1,
[97200]=1,[97800]=1,[98400]=1,[99000]=1,[99600]=1,[100200]=1,[105600]=3,[106200]=1,[106800]=1,[107400]=1,
[108000]=1,[108600]=1,[109200]=1,[109800]=1,[136200]=1,[137700]=2,[138900]=2,[141000]=1,
},
[1] = {
[39225]=1,[39450]=1,[40200]=1,[41025]=1,[42150]=1,[42450]=1,[48900]=1,[50100]=1,[51450]=1,[52200]=1,
[115200]=1,[115800]=1,[116400]=1,[117000]=1,[117600]=1,[118200]=1,[118800]=1,[119400]=1,[124800]=1,[125400]=1,
[126000]=1,[126600]=1,[127200]=1,[127800]=1,[128400]=1,[129000]=1,[136650]=2,[137100]=1,[138600]=1,[139050]=2,
[143700]=2,
},
[2] = {
[38625]=1,[38850]=1,[40500]=1,[41850]=1,[49200]=1,[49500]=1,[49800]=1,[51150]=1,[51600]=1,[86400]=1,
[86700]=1,[87000]=1,[87300]=1,[87600]=1,[87900]=1,[88200]=1,[88500]=1,[88800]=1,[89100]=1,[89400]=1,
[89700]=1,[90000]=1,[90300]=1,[90600]=1,[90900]=1,[135000]=2,[135900]=2,[137250]=2,[139800]=2,[140400]=1,
[142050]=2,[142500]=2,
},
[3] = {
[38700]=1,[41550]=1,[42075]=1,[42375]=1,[48000]=1,[48300]=1,[48600]=1,[49950]=1,[50400]=1,[50700]=1,
[51000]=1,[96300]=2,[96900]=2,[97500]=2,[98100]=2,[98700]=2,[99300]=2,[99900]=2,[100500]=2,[105900]=2,
[106500]=2,[107100]=2,[107700]=2,[108300]=2,[108900]=2,[109500]=2,[110100]=2,[115500]=1,[116100]=1,[116700]=1,
[117300]=1,[117900]=1,[118500]=1,[119100]=1,[119700]=1,[125100]=1,[125700]=1,[126300]=1,[126900]=1,[127500]=1,
[128100]=1,[128700]=1,[129300]=1,[134400]=1,[135600]=1,[137850]=2,[138750]=2,[139200]=1,[140700]=2,[141450]=2,
[141900]=1,[142650]=2,[143100]=1,
},
[4] = {
[44100]=1,[44625]=1,[47025]=1,[47325]=1,[53550]=1,[56100]=1,[56700]=1,[57300]=1,[100800]=3,[101400]=1,
[102000]=1,[102600]=1,[103200]=1,[103800]=1,[104400]=1,[105000]=1,[110400]=3,[111000]=1,[111600]=1,[112200]=1,
[112800]=1,[113400]=1,[114000]=1,[114600]=1,[145800]=1,[147300]=2,[148500]=2,[150600]=1,
},
[5] = {
[44025]=1,[44250]=1,[45000]=1,[45825]=1,[46950]=1,[47250]=1,[53700]=1,[54900]=1,[56250]=1,[57000]=1,
[120000]=1,[120600]=1,[121200]=1,[121800]=1,[122400]=1,[123000]=1,[123600]=1,[124200]=1,[129600]=1,[130200]=1,
[130800]=1,[131400]=1,[132000]=1,[132600]=1,[133200]=1,[133800]=1,[146250]=2,[146700]=1,[148200]=1,[148650]=2,
[153300]=2,
},
[6] = {
[43425]=1,[43650]=1,[45300]=1,[46650]=1,[54000]=1,[54300]=1,[54600]=1,[55950]=1,[56400]=1,[91200]=1,
[91500]=1,[91800]=1,[92100]=1,[92400]=1,[92700]=1,[93000]=1,[93300]=1,[93600]=1,[93900]=1,[94200]=1,
[94500]=1,[94800]=1,[95100]=1,[95400]=1,[95700]=1,[144600]=2,[145500]=2,[146850]=2,[149400]=2,[150000]=1,
[151650]=2,[152100]=2,
},
[7] = {
[43500]=1,[46350]=1,[46875]=1,[47175]=1,[52800]=1,[53100]=1,[53400]=1,[54750]=1,[55200]=1,[55500]=1,
[55800]=1,[101100]=2,[101700]=2,[102300]=2,[102900]=2,[103500]=2,[104100]=2,[104700]=2,[105300]=2,[110700]=2,
[111300]=2,[111900]=2,[112500]=2,[113100]=2,[113700]=2,[114300]=2,[114900]=2,[120300]=1,[120900]=1,[121500]=1,
[122100]=1,[122700]=1,[123300]=1,[123900]=1,[124500]=1,[129900]=1,[130500]=1,[131100]=1,[131700]=1,[132300]=1,
[132900]=1,[133500]=1,[134100]=1,[144000]=1,[145200]=1,[147450]=2,[148350]=2,[148800]=1,[150300]=2,[151050]=2,
[151500]=1,[152250]=2,[152700]=1,
},
}

local H = {}

local AM = {}
local Amethods = {}
AM.__index = function(t, k)
    if type(k) == 'number' then return 0 end
    return Amethods[k]
end
function H.arr(t, n) t.n = n; return setmetatable(t, AM) end
local OM = {}
OM.__index = function(t, k) if type(k) == 'number' then return nil end return Amethods[k] end
function H.oarr(t, n) t.n = n; return setmetatable(t, OM) end
function Amethods.push(a, v) a[a.n] = v; a.n = a.n + 1; return a.n end
function Amethods.slice(a, s, e)
    local n = a.n
    if s < 0 then s = n + s; if s < 0 then s = 0 end end
    if e == nil or e > n then e = n end
    if e < 0 then e = n + e; if e < 0 then e = 0 end end
    local r = {}; local c = 0
    for i = s, e - 1 do r[c] = a[i]; c = c + 1 end
    return H.arr(r, c)
end
function Amethods.copy(a) return Amethods.slice(a, 0, a.n) end
function Amethods.indexOf(a, v) for i = 0, a.n - 1 do if rawget(a, i) == v then return i end end return -1 end
function Amethods.remove(a, v)
    local i = Amethods.indexOf(a, v)
    if i < 0 then return false end
    for j = i, a.n - 2 do a[j] = a[j + 1] end
    a[a.n - 1] = nil; a.n = a.n - 1
    return true
end

function H.class(base)
    local C = {}; C.__index = C
    if base then setmetatable(C, {__index = base}) end
    C.new = function(...)
        local o = base and base.new(...) or {}
        return setmetatable(o, C)
    end
    return C
end

function H.mod(a, b) return math.fmod(a, b) end
function H.tern(c, a, b) if c then return a() else return b() end end

local smt = getmetatable('').__index
smt.endsWith = function(s, suf) return suf == '' or string.sub(s, -#suf) == suf end

local Std = {}
function Std.int(v)
    if v ~= v or v == math.huge or v == -math.huge then return 0 end
    local t
    if v >= 0 then t = math.floor(v) else t = -math.floor(-v) end
    if t >= -2147483648 and t <= 2147483647 then return t end
    if Std.WRAP then
        t = math.fmod(t, 4294967296)
        if t >= 2147483648 then t = t - 4294967296 elseif t < -2147483648 then t = t + 4294967296 end
        return t
    end
    return -2147483648
end
local Math = {PI = math.pi, NaN = 0/0}
function Math.floor(v) return math.floor(v) end
function Math.ceil(v) return math.ceil(v) end
function Math.abs(v) return math.abs(v) end
function Math.sqrt(v) return math.sqrt(v) end
function Math.max(a, b) return math.max(a, b) end
function Math.min(a, b) return math.min(a, b) end
function Math.sin(v) return math.sin(v) end
function Math.cos(v) return math.cos(v) end

local FlxMath = {squareRootOfTwo = 1.41421356237309514547}
function FlxMath.roundDecimal(v, p) local m = 1; for i = 1, p do m = m * 10 end return math.floor(v * m + 0.5) / m end
function FlxMath.lerp(a, b, r) return a + r * (b - a) end
function FlxMath.fastSin(n)
    n = n * 0.3183098862
    if n > 1 then n = n - 2 * math.floor(math.ceil(n) / 2)
    elseif n < -1 then n = n + 2 * math.floor(math.ceil(-n) / 2) end
    if n > 0 then return n * (3.1 + n * (0.5 + n * (-7.2 + n * 3.6))) end
    return n * (3.1 - n * (0.5 + n * (7.2 + n * 3.6)))
end
function FlxMath.fastCos(n) return FlxMath.fastSin(n + 1.570796327) end

local Conductor = {songPosition = 0, stepCrochet = 0}
local FlxG = {height = 720, width = 1280, save = {data = {downscroll = false}}, camera = {zoom = 1}}
local PlayState = {SONG = {speed = 2.2}, storyDifficulty = 2, playstate = nil}
local PlayMoving = {oxlist = H.arr({[0] = 50, 162, 274, 386}, 4), poxlist = H.arr({[0] = 690, 802, 914, 1026}, 4)}
local Note = {noteWidth = H.arr({[0] = 110, 110, 110, 110}, 4), noteHeight = H.arr({[0] = 108, 108, 108, 108}, 4), swagWidth = 160 * 0.7}

local NoteObject, RenderPath, rPeace, mPeace
NoteObject = H.class(nil)
function NoteObject.toScreen(x, y, z)
  local nx = (640 + (((((x - 640)) / (z))) * 200))
  local ny = (360 + (((((y - 360)) / (z))) * 200))
  return H.arr({[0]=nx, ny}, 2)
end
function NoteObject.toWorld(x, y, z)
  if z == nil then z = (200 / 7) end
  local nx = (((((x - 640)) / 0.7) + 640))
  local ny = (((((y - 360)) / 0.7) + 360))
  return H.arr({[0]=nx, ny, z}, 3)
end
local function spinTrig(a)
  local r = ((a / 180) * Math.PI)
  return FlxMath.fastCos(r), FlxMath.fastSin(r)
end
local function spinPoint(x, y, z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen)
  local xx = x
  local yy = y
  if screen then
    xx = (((((x - 640)) / 0.7) + 640))
    yy = (((((y - 360)) / 0.7) + 360))
  end
  local gapx = (xx - midx)
  local gapy = (midy - yy)
  local gapz = (midz - z)
  local nx = (((midx + ((cya * cza) * gapx)) + (((((-sza) * cxa) + ((sxa * sya) * cza))) * gapy)) + ((((sxa * sza) + ((cxa * sya) * cza))) * gapz))
  local ny = (((midy - ((cya * sza) * gapx)) - ((((cxa * cza) + ((sxa * sya) * sza))) * gapy)) - (((((-sxa) * cza) + ((cxa * sya) * sza))) * gapz))
  local nz = (((midz + (sya * gapx)) - ((sxa * cya) * gapy)) - ((cxa * cya) * gapz))
  return nx, ny, nz
end
local function spinStages(ax, ay, az, midx, midy, midz)
  local n = ax.n
  if n < 1 then n = 1 end
  local st = {}
  for i = 0, n - 1 do
    local cxa, sxa = spinTrig(ax[i])
    local cya, sya = spinTrig(ay[i])
    local cza, sza = spinTrig(az[i])
    local mx, my, mz = midx[i], midy[i], midz[i]
    if mx == nil then mx = 640 end
    if my == nil then my = 360 end
    if mz == nil then mz = (200 / 0.7) end
    st[i + 1] = {cxa, sxa, cya, sya, cza, sza, mx, my, mz}
  end
  return st, n
end
local function spinChain(x, y, z, st, n, screen)
  local s = st[1]
  local nx, ny, nz = spinPoint(x, y, z, s[1], s[2], s[3], s[4], s[5], s[6], s[7], s[8], s[9], screen)
  for i = 2, n do
    s = st[i]
    nx, ny, nz = spinPoint(nx, ny, nz, s[1], s[2], s[3], s[4], s[5], s[6], s[7], s[8], s[9], false)
  end
  return nx, ny, nz
end
local function screenX(x, z) return (640 + (((((x - 640)) / (z))) * 200)) end
local function screenY(y, z) return (360 + (((((y - 360)) / (z))) * 200)) end
local function quadArrays(x0, y0, z0, x1, y1, z1, x2, y2, z2, x3, y3, z3)
  return H.arr({[0]=H.arr({[0]=screenX(x0, z0), screenY(y0, z0), screenX(x1, z1), screenY(y1, z1), screenX(x2, z2), screenY(y2, z2), screenX(x3, z3), screenY(y3, z3)}, 8),
    H.arr({[0]=0, 0, (200 / z0), 1, 0, (200 / z1), 0, 1, (200 / z2), 1, 1, (200 / z3)}, 12)}, 2)
end
local function emptyQuad()
  return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), H.arr({[0]=0, 0, 1, 0, 0, 1, 1, 1}, 8)}, 2)
end
function NoteObject.triangles(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
  if midx == nil then midx = 640 end
  if midy == nil then midy = 360 end
  if midz == nil then midz = (200 / 0.7) end
  if screen == nil then screen = true end
  local cxa, sxa = spinTrig(ax)
  local cya, sya = spinTrig(ay)
  local cza, sza = spinTrig(az)
  local cx, cy, cz = spinPoint(x, (y + height), z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, true)
  if (cz <= 0) then return emptyQuad() end
  local x0, y0, z0 = spinPoint(x, y, z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen)
  local x1, y1, z1 = spinPoint((x + width), y, z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen)
  local x2, y2, z2 = cx, cy, cz
  if not screen then x2, y2, z2 = spinPoint(x, (y + height), z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen) end
  local x3, y3, z3 = spinPoint((x + width), (y + height), z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen)
  return quadArrays(x0, y0, z0, x1, y1, z1, x2, y2, z2, x3, y3, z3)
end
function NoteObject.worldSpin(x, y, z, ax, ay, az, midx, midy, midz, screen)
  if midx == nil then midx = 640 end
  if midy == nil then midy = 360 end
  if midz == nil then midz = (200 / 0.7) end
  if screen == nil then screen = true end
  local cxa, sxa = spinTrig(ax)
  local cya, sya = spinTrig(ay)
  local cza, sza = spinTrig(az)
  local nx, ny, nz = spinPoint(x, y, z, cxa, sxa, cya, sya, cza, sza, midx, midy, midz, screen)
  return H.arr({[0]=NoteObject.toScreen(nx, ny, nz), H.arr({[0]=nz, nx, ny}, 3)}, 2)
end
function NoteObject.multiWorldSpin(x, y, z, ax, ay, az, midx, midy, midz, screen)
  if screen == nil then screen = true end
  local st, n = spinStages(ax, ay, az, midx, midy, midz)
  local nx, ny, nz = spinChain(x, y, z, st, n, screen)
  return H.arr({[0]=NoteObject.toScreen(nx, ny, nz), H.arr({[0]=nz}, 1)}, 2)
end
function NoteObject.multiTriangles(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
  if screen == nil then screen = true end
  local st, n = spinStages(ax, ay, az, midx, midy, midz)
  local cx, cy, cz = spinChain(x, (y + height), z, st, n, true)
  if (cz <= 0) then return emptyQuad() end
  local x0, y0, z0 = spinChain(x, y, z, st, n, screen)
  local x1, y1, z1 = spinChain((x + width), y, z, st, n, screen)
  local x2, y2, z2 = cx, cy, cz
  if not screen then x2, y2, z2 = spinChain(x, (y + height), z, st, n, screen) end
  local x3, y3, z3 = spinChain((x + width), (y + height), z, st, n, screen)
  return quadArrays(x0, y0, z0, x1, y1, z1, x2, y2, z2, x3, y3, z3)
end

RenderPath = H.class(nil)
function RenderPath.new(mode, pars, isSplash)
  local self = setmetatable({}, RenderPath)
  self.isSplash = false
  self.bili = 1
  if isSplash == nil then isSplash = false end
  self.mode = mode
  self.par = pars
  self.isSplash = isSplash
  return self
end
function RenderPath:start(head, tail)
  local uvt = H.arr({[0]=0, head, 1, head, 0, tail, 1, tail}, 8)
  local sw1 = self.mode
  if sw1 == 0 then
    local sorder = (((self.par[0] + head)) / self.par[1])
    local eorder = (((self.par[0] + tail)) / self.par[1])
    local ang1 = (sorder * ((2 * Math.PI)))
    local ang2 = (eorder * ((2 * Math.PI)))
    local x1 = (self.par[2] - (FlxMath.fastSin(ang1) * self.par[4]))
    local y1 = (self.par[3] + (FlxMath.fastCos(ang1) * self.par[4]))
    local x2 = (self.par[2] - (FlxMath.fastSin(ang2) * self.par[4]))
    local y2 = (self.par[3] + (FlxMath.fastCos(ang2) * self.par[4]))
    return H.arr({[0]=H.arr({[0]=self.par[2], self.par[3], x1, y1, self.par[2], self.par[3], x2, y2}, 8), uvt}, 2)
  elseif sw1 == 1 then
    local sdist = FlxMath.lerp(self.par[0], self.par[1], head)
    local edist = FlxMath.lerp(self.par[0], self.par[1], tail)
    local tael = tail
    if ((self.par[6] > 0) and (sdist > self.par[6])) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    if ((self.par[6] > 0) and (edist > self.par[6])) then
      tael = (head + ((((self.par[6] - sdist)) / ((edist - sdist))) * ((tail - head))))
      edist = self.par[6]
    end
    local ang = ((self.par[5] / 180) * Math.PI)
    local x1 = ((self.par[2] - ((FlxMath.fastCos(ang) * self.par[4]) / 2)) - (FlxMath.fastSin(ang) * sdist))
    local y1 = ((self.par[3] - ((FlxMath.fastSin(ang) * self.par[4]) / 2)) + (FlxMath.fastCos(ang) * sdist))
    local x2 = ((self.par[2] + ((FlxMath.fastCos(ang) * self.par[4]) / 2)) - (FlxMath.fastSin(ang) * sdist))
    local y2 = ((self.par[3] + ((FlxMath.fastSin(ang) * self.par[4]) / 2)) + (FlxMath.fastCos(ang) * sdist))
    local x3 = ((self.par[2] - ((FlxMath.fastCos(ang) * self.par[4]) / 2)) - (FlxMath.fastSin(ang) * edist))
    local y3 = ((self.par[3] - ((FlxMath.fastSin(ang) * self.par[4]) / 2)) + (FlxMath.fastCos(ang) * edist))
    local x4 = ((self.par[2] + ((FlxMath.fastCos(ang) * self.par[4]) / 2)) - (FlxMath.fastSin(ang) * edist))
    local y4 = ((self.par[3] + ((FlxMath.fastSin(ang) * self.par[4]) / 2)) + (FlxMath.fastCos(ang) * edist))
    uvt = H.arr({[0]=0, head, 1, head, 0, tael, 1, tael}, 8)
    return H.arr({[0]=H.arr({[0]=x1, y1, x2, y2, x3, y3, x4, y4}, 8), uvt}, 2)
  end
  return nil
end

mPeace = H.class(nil)
mPeace.generated = 0
function mPeace.reset()
  mPeace.generated = 0
end
function mPeace.pos(daNote)
  if ((daNote.strumTime < 38100.0) or (((daNote.strumTime <= 38400.0) and daNote.mustPress))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    if daNote.isSustainNote then
      daNote.z = (((daNote.strumTime - Conductor.songPosition)) * 2.5)
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(0, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, daNote.sustainOrder}, 5))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      daNote.wy = (360 + (FlxMath.fastSin(((Conductor.songPosition / 1200) * Math.PI)) * 200))
      daNote.wx = ((100 + (daNote.noteData * 360)) + (FlxMath.fastCos(((daNote.strumTime / 1200) * Math.PI)) * 100))
      daNote.z = (((daNote.strumTime - Conductor.songPosition)) * 2.5)
      if daNote.isEnd then
        daNote.wy = (360 + (FlxMath.fastSin(((((Conductor.songPosition + (daNote.sustainLength * Conductor.stepCrochet))) / 1200) * Math.PI)) * 200))
        daNote.offsetWhenDraw = false
      end
      daNote:scaleW()
    end
  elseif ((daNote.strumTime >= 38100) and (((daNote.strumTime < 57525) or (((daNote.strumTime <= 57600) and daNote.mustPress))))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    if daNote.isSustainNote then
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(1, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, daNote.spec}, 5))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    elseif (daNote.spec == 0) then
      local x = (280 + (daNote.noteData * 240))
      local y = (600 + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * FlxMath.squareRootOfTwo))
      local abc = NoteObject.triangles((x - (daNote.width / 2)), (y - (daNote.height / 2)), 250, daNote.width, daNote.height, (-45), 0, 0, x, 600, 250, false)
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      daNote:render(abc[0], abc[1])
    else
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      daNote.wx = (640 + (FlxMath.fastCos(((daNote.strumTime / 600) * Math.PI)) * 500))
      daNote.wy = ((400 + (FlxMath.fastSin(((daNote.strumTime / 600) * Math.PI)) * 200)) + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      if (daNote.strumTime >= 48000) then
        daNote.wx = (640 + (FlxMath.fastCos(((daNote.strumTime / 600) * Math.PI)) * 500))
        daNote.wy = ((400 + (FlxMath.fastSin(((daNote.strumTime / 300) * Math.PI)) * 200)) + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      end
      if daNote.isEnd then
        daNote.offsetWhenDraw = false
      end
      daNote:scaleW()
    end
  elseif ((daNote.strumTime >= 57600) and (((daNote.strumTime < 76500) or (((daNote.strumTime < 76800) and daNote.mustPress))))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.36 or 0.6)
    end
    local cang = (0.125 + (0.25 * daNote.noteData))
    if (Conductor.songPosition >= 67200) then
      cang = cang + ((Conductor.songPosition / 1200))
    end
    daNote.z = (200 + (640 * FlxMath.fastSin((cang * Math.PI))))
    if daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(2, H.arr({[0]=1, (daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, cang, (((((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit))))))))) and 1 or 0))}, 6))
      daNote:pathrender()
    else
      daNote.renderer = rPeace.new(2, H.arr({[0]=0, daNote.strumTime, daNote.width, daNote.height, cang}, 5))
      daNote:pathrender()
    end
  elseif ((daNote.strumTime >= 76800) and (daNote.strumTime < 96000)) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    daNote.visible = true
    local ang = 0
    local anglist = H.arr({[0]=(-90), 180, 0, 90}, 4)
    if (Conductor.songPosition < 76800) then
      ang = ((((76800 - Conductor.songPosition)) / 300) * 180)
    end
    if (Conductor.songPosition >= 86700) then
      if (H.mod(Conductor.songPosition, 300) < 50) then
        ang = (((((Math.floor((Conductor.songPosition / 300)) - 1) + ((H.mod(Conductor.songPosition, 300)) / 50))) * 380) / 16)
      else
        ang = ((Math.floor((Conductor.songPosition / 300)) * 380) / 16)
      end
    end
    if (daNote.spec == 1) then
      if daNote.mustPress then
        daNote.visible = (Conductor.songPosition >= 90900)
      else
        daNote.visible = ((daNote.strumTime - Conductor.songPosition) < 300)
      end
      daNote.x = (640 - (daNote.width / 2))
      daNote.y = (260 - (daNote.height / 2))
    elseif daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      local sdist = (((-(((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet))) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2)
      local edist = (((-((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet) - len))) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2)
      ang = (ang + anglist[daNote.noteData])
      daNote.renderer = RenderPath.new(1, H.arr({[0]=sdist, edist, (640 + (300 * FlxMath.fastSin(((ang / 180) * Math.PI)))), (360 - (300 * FlxMath.fastCos(((ang / 180) * Math.PI)))), (daNote.width * 0.7), ang, 300}, 7))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      local dis = (300 + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2))
      daNote.angle = ang
      ang = (ang + anglist[daNote.noteData])
      daNote.x = ((640 + (FlxMath.fastSin(((ang / 180) * Math.PI)) * dis)) - (daNote.width / 2))
      daNote.y = ((360 - (FlxMath.fastCos(((ang / 180) * Math.PI)) * dis)) - (daNote.height / 2))
      if (dis < 0) then
        daNote.visible = false
      end
    end
  elseif ((daNote.strumTime >= 96000) and (daNote.strumTime <= 115050)) then
    local ang = 0
    if (Conductor.songPosition >= 105600) then
      ang = ((Conductor.songPosition / 1200) * 360)
    elseif (Conductor.songPosition >= 96000) then
      ang = ((Conductor.songPosition / 2400) * 360)
    end
    daNote.wy = NoteObject.toWorld(640, (FlxG.save.data.downscroll and ((450 + (Note.noteHeight[daNote.noteData] / 2))) or ((150 + (Note.noteHeight[daNote.noteData] / 2)))))[1]
    local cx = NoteObject.toWorld((daNote.mustPress and 1040 or 240), 360)[0]
    local dx = 0
    local adj = true
    if (daNote.spec == 3) then
      if (not daNote.mustPress) then
        if (Conductor.songPosition >= 105300) then
          daNote.visible = true
          adj = false
          daNote.angle = ((((-540) + ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and 1 or (-1))))
          local x = ((H.mod(Conductor.songPosition, 300)) / 50)
          daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 50) / 3) * ((FlxG.save.data.downscroll and (-1) or 1))))
          local ex = NoteObject.toWorld(1040, 360)[0]
          daNote.wx = FlxMath.lerp((ex + 240), (cx - 240), (((Conductor.songPosition - 105300)) / 300))
          daNote.z = ((200 / 0.7) + (FlxMath.fastSin(((ang / 180) * Math.PI)) * (((-100) + ((((Conductor.songPosition - 105300)) / 3) * 2)))))
        elseif ((Conductor.songPosition >= 94800) and (daNote.strumTime < 105300)) then
          daNote.visible = true
          if (Conductor.songPosition < 94900) then
            dx = (((-240) - daNote.width) + ((daNote.width * ((Conductor.songPosition - 83900))) / 100))
            daNote.wy = NoteObject.toWorld(640, (300 + (Note.noteHeight[daNote.noteData] / 2)))[1]
          elseif (Conductor.songPosition < 95100) then
            dx = (-240)
            daNote.wy = NoteObject.toWorld(640, (300 + (Note.noteHeight[daNote.noteData] / 2)))[1]
          elseif (Conductor.songPosition < 95700) then
            dx = (-240)
            daNote.angle = ((360 * (H.mod(Conductor.songPosition, 150))) / 150)
            daNote.wy = NoteObject.toWorld(640, (300 + (Note.noteHeight[daNote.noteData] / 2)))[1]
          else
            dx = (-240)
            daNote.angle = ((360 * (H.mod(Conductor.songPosition, 150))) / 150)
            local x = (((Conductor.songPosition - 95700)) / 50)
            daNote.wy = NoteObject.toWorld(640, (((((((((-0.485702260396) * x) * x) + (2.41421356237 * x))) * 50) * ((FlxG.save.data.downscroll and (-1) or 1))) + 300) + (Note.noteHeight[daNote.noteData] / 2)))[1]
          end
        else
          daNote.visible = false
        end
      else
        if (Conductor.songPosition >= 110100) then
          daNote.visible = true
          adj = false
          daNote.angle = ((((-540) + ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
          local x = ((H.mod(Conductor.songPosition, 300)) / 50)
          daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 50) / 3) * ((FlxG.save.data.downscroll and (-1) or 1))))
          local ex = NoteObject.toWorld(240, 360)[0]
          daNote.wx = FlxMath.lerp((ex + 240), (cx - 240), (((Conductor.songPosition - 110100)) / 300))
          daNote.z = ((200 / 0.7) + (FlxMath.fastSin(((ang / 180) * Math.PI)) * (((-100) + ((((Conductor.songPosition - 110100)) / 3) * 2)))))
        elseif ((Conductor.songPosition >= 100500) and (daNote.strumTime < 110100)) then
          daNote.visible = true
          adj = false
          daNote.angle = ((((-540) + ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
          local x = ((H.mod(Conductor.songPosition, 300)) / 50)
          daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 50) / 3) * ((FlxG.save.data.downscroll and (-1) or 1))))
          local ex = NoteObject.toWorld(240, 360)[0]
          daNote.wx = FlxMath.lerp((ex + 240), (cx - 240), (((Conductor.songPosition - 100500)) / 300))
          daNote.z = ((200 / 0.7) + (FlxMath.fastSin(((ang / 180) * Math.PI)) * (((-100) + ((((Conductor.songPosition - 100500)) / 3) * 2)))))
        else
          daNote.visible = false
        end
      end
    elseif (daNote.spec == 0) then
      dx = (160 * ((daNote.noteData - 1.5)))
      if (((((((Conductor.songPosition >= 96000) and (Conductor.songPosition < 100800)) and (not daNote.mustPress))) or ((((Conductor.songPosition >= 100800) and (Conductor.songPosition < 105600)) and daNote.mustPress))) or ((((Conductor.songPosition >= 105600) and (Conductor.songPosition < 110400)) and (not daNote.mustPress)))) or ((((Conductor.songPosition >= 110400) and (Conductor.songPosition < 115200)) and daNote.mustPress))) then
        local x = ((H.mod(Conductor.songPosition, 300)) / 50)
        daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 100) / 6.3) * ((FlxG.save.data.downscroll and 1 or (-1)))))
      end
      if FlxG.save.data.downscroll then
        daNote.wy = daNote.wy + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      else
        daNote.wy = daNote.wy - ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      end
    else
      if ((((((Conductor.songPosition >= 96000) and (Conductor.songPosition < 100500))) or (((Conductor.songPosition >= 105600) and (Conductor.songPosition < 110100))))) and (not daNote.mustPress)) then
        daNote.visible = true
        if (H.mod(Conductor.songPosition, 600) < 300) then
          daNote.animation:play("redsync")
          dx = ((-240) + (((H.mod(Conductor.songPosition, 300)) / 300) * 480))
          daNote.angle = (((540 - ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
        else
          daNote.animation:play("purplesync")
          dx = (240 - (((H.mod(Conductor.songPosition, 300)) / 300) * 480))
          daNote.angle = ((((-540) + ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
        end
        local x = ((H.mod(Conductor.songPosition, 300)) / 50)
        daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 50) / 3) * ((FlxG.save.data.downscroll and (-1) or 1))))
      elseif ((((((Conductor.songPosition >= 100800) and (Conductor.songPosition < 105300))) or (Conductor.songPosition >= 110400))) and daNote.mustPress) then
        daNote.visible = true
        if (H.mod(Conductor.songPosition, 600) < 300) then
          daNote.animation:play("redsync")
          dx = ((-240) + (((H.mod(Conductor.songPosition, 300)) / 300) * 480))
          daNote.angle = (((540 - ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
        else
          daNote.animation:play("purplesync")
          dx = (240 - (((H.mod(Conductor.songPosition, 300)) / 300) * 480))
          daNote.angle = ((((-540) + ((540 * (H.mod(Conductor.songPosition, 300))) / 300))) * ((FlxG.save.data.downscroll and (-1) or 1)))
        end
        local x = ((H.mod(Conductor.songPosition, 300)) / 50)
        if (Conductor.songPosition < 114900) then
          daNote.wy = daNote.wy + ((((((((-x) * x) + (6 * x))) * 50) / 3) * ((FlxG.save.data.downscroll and (-1) or 1))))
        end
      else
        daNote.visible = false
      end
    end
    if adj then
      daNote.wx = (640 + (FlxMath.fastCos(((ang / 180) * Math.PI)) * ((cx - 640))))
      daNote.wx = daNote.wx + (dx)
      daNote.z = ((200 / 0.7) + (FlxMath.fastSin(((ang / 180) * Math.PI)) * ((daNote.mustPress and 100 or (-100)))))
    end
    daNote:scaleW()
    if (daNote.spec ~= 0) then
      daNote.z = daNote.z - (1)
    end
  elseif ((daNote.strumTime >= 115200) and (((daNote.strumTime < 134400) or (((daNote.strumTime < 134500) and daNote.mustPress))))) then
    if (daNote.spec == 0) then
      local tx = H.mod(Conductor.songPosition, 300)
      local x = ((((tx >= 150) and (tx - 300) or tx)) / 50)
      daNote.z = ((((((((-0.1) * x) * x) * x) + (0.233333333333 * x))) * 100) + 200)
      if (tx < 150) then
        daNote.z = daNote.z + (400)
      end
      if (Conductor.songPosition < 115200) then
        daNote.z = daNote.z + ((Math.floor((((115200 - Conductor.songPosition)) / 1200)) * 1600))
      end
      daNote.wx = NoteObject.toWorld(((H.tern(daNote.mustPress, function() return PlayMoving.poxlist[daNote.noteData] end, function() return PlayMoving.oxlist[daNote.noteData] end)) + (Note.noteWidth[daNote.noteData] / 2)), 360)[0]
      daNote.wy = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and 550 or 50)) + (Note.noteHeight[daNote.noteData] / 2)))[1]
      daNote.wy = daNote.wy + (((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / ((FlxG.save.data.downscroll and 0.7 or (-0.7)))))
      daNote.z = daNote.z + (((400 * ((1 - (H.mod(Math.floor((Conductor.songPosition / 300)), 2))))) - 200))
      if (daNote.mustPress and (H.mod(Conductor.songPosition, 1200) >= 600)) then
        daNote.z = daNote.z + (800)
      end
      if ((not daNote.mustPress) and (H.mod(Conductor.songPosition, 1200) < 600)) then
        daNote.z = daNote.z + (800)
      end
      if (Conductor.songPosition > 124800) then
        if (daNote.isEnd and (Conductor.songPosition < daNote.strumTime)) then
          local sum = ((daNote.sustainLength * 300) / 4)
          local len = 0
          if (Conductor.songPosition > (daNote.strumTime - ((daNote.sustainLength * 300) / 4))) then
            len = ((Conductor.songPosition - daNote.strumTime) + ((daNote.sustainLength * 300) / 4))
          end
          len = (((sum - len)) / sum)
          local diff = (100 * FlxMath.fastSin((((H.mod((((Conductor.songPosition + 150) - (150 * len))), 300)) / 300) * Math.PI)))
          if (((H.mod(Conductor.songPosition, 300)) / 300) >= (((len + 1)) / 2)) then
            diff = 0
          end
          local sw1 = daNote.noteData
          if sw1 == 0 then
            daNote.wx = daNote.wx - (diff)
          elseif sw1 == 1 then
            daNote.wy = daNote.wy + (diff)
          elseif sw1 == 2 then
            daNote.wy = daNote.wy - (diff)
          elseif sw1 == 3 then
            daNote.wx = daNote.wx + (diff)
          end
        elseif (H.mod(Conductor.songPosition, 300) <= 150) then
          local diff = (100 * FlxMath.fastCos((((H.mod(Conductor.songPosition, 150)) / 300) * Math.PI)))
          local sw2 = daNote.noteData
          if sw2 == 0 then
            daNote.wx = daNote.wx - (diff)
          elseif sw2 == 1 then
            daNote.wy = daNote.wy + (diff)
          elseif sw2 == 2 then
            daNote.wy = daNote.wy - (diff)
          elseif sw2 == 3 then
            daNote.wx = daNote.wx + (diff)
          end
        end
      end
      if daNote.isEnd then
        daNote.offsetWhenDraw = false
        daNote.clones[0].offsetWhenDraw = false
      end
      if daNote.isSustainNote then
        local len = Conductor.stepCrochet
        if (not daNote.animation.curAnim.name:endsWith("hold")) then
          len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
        end
        daNote.renderer = rPeace.new(3, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, (daNote.mustPress and 1 or 0), daNote.z, daNote.sustainOrder, daNote.sustainLength}, 8))
        if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
          daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
        end
        daNote:pathrender()
        if ((daNote.strumTime - Conductor.songPosition) <= 1500) then
          daNote.clones[0].renderer = rPeace.new(3, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, (daNote.mustPress and 1 or 0), (daNote.z + 1600)}, 6))
          daNote.clones[0].renderer.bili = daNote.renderer.bili
          daNote.clones[0]:pathrender()
        end
      else
        daNote:scaleW()
        if ((daNote.strumTime - Conductor.songPosition) <= 1500) then
          daNote.clones[0].visible = true
          daNote.clones[0].alpha = daNote.alpha
          daNote.clones[0].wx = daNote.wx
          daNote.clones[0].wy = daNote.wy
          daNote.clones[0].z = (daNote.z + 1600)
          daNote.clones[0]:scaleW()
        end
      end
    else
      daNote.alpha = (daNote.mustPress and 1 or 0.6)
      daNote.visible = H.tern(daNote.mustPress, function() return (H.tern((daNote.noteData == 1), function() return (((((Conductor.songPosition >= 119400) and (daNote.strumTime < 126000))) or (Conductor.songPosition >= 129000))) end, function() return (((((Conductor.songPosition >= 119700) and (daNote.strumTime < 126000))) or (Conductor.songPosition >= 129300))) end)) end, function() return (((daNote.strumTime - Conductor.songPosition) <= 600)) end)
      daNote.wy = 360
      daNote.wx = (640 + (250 * FlxMath.fastCos(((daNote.strumTime / 300) * Math.PI))))
      daNote.z = ((200 / 0.7) - (100 * FlxMath.fastSin(((daNote.strumTime / 300) * Math.PI))))
      daNote:scaleW()
    end
  elseif ((daNote.strumTime >= 134400) and (((daNote.strumTime < 153600) or (((daNote.strumTime < 153700) and daNote.mustPress))))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    if daNote.isSustainNote then
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(1, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, daNote.spec}, 5))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    elseif (daNote.spec == 0) then
      local x = (280 + (daNote.noteData * 240))
      local y = (600 + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * FlxMath.squareRootOfTwo))
      local abc = NoteObject.triangles((x - (daNote.width / 2)), (y - (daNote.height / 2)), 250, daNote.width, daNote.height, (-45), 0, 0, x, 600, 250, false)
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      daNote:render(abc[0], abc[1])
    else
      daNote.z = (250 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      daNote.wx = (340 + (FlxMath.fastCos(((daNote.strumTime / 600) * Math.PI)) * 200))
      daNote.wy = ((400 + (FlxMath.fastSin(((daNote.strumTime / 600) * Math.PI)) * 200)) + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      if (daNote.spec == 2) then
        daNote.wx = (940 - (FlxMath.fastCos(((daNote.strumTime / 600) * Math.PI)) * 200))
      end
      if daNote.isEnd then
        daNote.offsetWhenDraw = false
      end
      daNote:scaleW()
    end
  elseif ((daNote.strumTime >= 153600) and (((daNote.strumTime < 172800) or (((daNote.strumTime < 172900) and daNote.mustPress))))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    local ang = (((Conductor.songPosition / 2400)) * 360)
    local anglist = H.arr({[0]=(-90), 180, 0, 90}, 4)
    if daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(4, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), (daNote.width * 0.7), anglist[daNote.noteData]}, 4))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      local dis = (300 + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2))
      local x = ((640 + (FlxMath.fastSin(((anglist[daNote.noteData] / 180) * Math.PI)) * dis)) - (daNote.width * 0.35))
      local y = ((360 - (FlxMath.fastCos(((anglist[daNote.noteData] / 180) * Math.PI)) * dis)) - (daNote.height * 0.35))
      local z = (200 + (360 * FlxMath.fastSin((Math.PI / 12))))
      local abc = NoteObject.multiTriangles(x, y, z, (daNote.width * 0.7), (daNote.height * 0.7), H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))
      daNote:render(abc[0], abc[1])
      if (dis < 0) then
        daNote.visible = false
      end
    end
  elseif ((daNote.strumTime >= 172800) and (not daNote.mustPress)) then
    daNote.z = (1000 - ((100 * ((daNote.strumTime - Conductor.songPosition))) / 300))
    daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    if daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rPeace.new(5, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width}, 3))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      local dis = ((((daNote.strumTime - Conductor.songPosition)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 4)
      local ang = (((daNote.strumTime - Conductor.songPosition)) / 600)
      daNote.wx = (640 + (FlxMath.fastCos((ang * Math.PI)) * dis))
      daNote.wy = (360 + (FlxMath.fastSin((ang * Math.PI)) * dis))
      daNote:scaleW()
    end
  else
    if FlxG.save.data.downscroll then
      daNote.y = ((550 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    else
      daNote.y = ((50 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
  end
end
function mPeace.spos(dastrum)
  if (Conductor.songPosition < 0) then
    dastrum.mustBeKilled = true
  elseif (((Conductor.songPosition > 38100) and (Conductor.songPosition < 57600)) and (dastrum.spec ~= 2)) then
    if (dastrum.spec == 0) then
      if (Conductor.songPosition < 38200) then
        dastrum.alpha = (((Conductor.songPosition - 38100)) / 100)
      else
        dastrum.alpha = 1
      end
      local x = (280 + (dastrum.ID * 240))
      local y = 600
      local w = dastrum.width
      local h = dastrum.height
      if (dastrum.animation.curAnim.name == "confirm") then
        w = w * ((238 / 157))
        h = h * ((235 / 154))
      end
      local abc = NoteObject.triangles((x - (w / 2)), (y - (h / 2)), 250, w, h, (-45), 0, 0, x, 600, 250, false)
      dastrum.z = 250
      dastrum:render(abc[0], abc[1])
      dastrum.z = 99999
    else
      if (Conductor.songPosition < 38200) then
        dastrum.alpha = (((Conductor.songPosition - 38100)) / 1000)
      else
        dastrum.alpha = 0.1
      end
      dastrum.z = 250
      dastrum.wx = (640 + (FlxMath.fastCos(((Conductor.songPosition / 600) * Math.PI)) * 500))
      dastrum.wy = (400 + (FlxMath.fastSin(((Conductor.songPosition / 600) * Math.PI)) * 200))
      if (Conductor.songPosition >= 48000) then
        dastrum.wx = (640 + (FlxMath.fastCos(((Conductor.songPosition / 600) * Math.PI)) * 500))
        dastrum.wy = (400 + (FlxMath.fastSin(((Conductor.songPosition / 300) * Math.PI)) * 200))
      end
      dastrum:scaleW()
    end
  elseif ((Conductor.songPosition >= 57400) and (((Conductor.songPosition < 76500) or (((Conductor.songPosition < 77100) and (dastrum.spec == 2)))))) then
    if (dastrum.spec == 2) then
      local cang = (0.125 + (0.25 * dastrum.ID))
      if (Conductor.songPosition >= 67200) then
        cang = cang + ((Conductor.songPosition / 1200))
      end
      dastrum.z = (200 + (640 * FlxMath.fastSin((cang * Math.PI))))
      dastrum.renderer = rPeace.new(2, H.arr({[0]=2, (((dastrum.animation.curAnim.name == "confirm") and 1 or 0)), dastrum.width, dastrum.height, cang}, 5))
      dastrum:pathrender()
      if (Conductor.songPosition >= 77000) then
        dastrum.mustBeKilled = true
      end
    else
      dastrum.alpha = dastrum.alpha - (0.05)
      if (dastrum.alpha <= 0) then
        dastrum.mustBeKilled = true
      end
    end
  elseif ((Conductor.songPosition >= 76500) and (Conductor.songPosition < 96000)) then
    local r = 300
    dastrum.alpha = 1
    if (Conductor.songPosition < 76800) then
      r = ((300 * ((Conductor.songPosition - 76500))) / 300)
      dastrum.alpha = (((Conductor.songPosition - 76500)) / 300)
    end
    local ang = 0
    local anglist = H.arr({[0]=(-90), 180, 0, 90}, 4)
    if (Conductor.songPosition < 76800) then
      ang = ((((76800 - Conductor.songPosition)) / 300) * 180)
    end
    if (Conductor.songPosition >= 86700) then
      if (H.mod(Conductor.songPosition, 300) < 50) then
        ang = (((((Math.floor((Conductor.songPosition / 300)) - 1) + ((H.mod(Conductor.songPosition, 300)) / 50))) * 380) / 16)
      else
        ang = ((Math.floor((Conductor.songPosition / 300)) * 380) / 16)
      end
    end
    if (dastrum.spec == 0) then
      dastrum.angle = ang
      ang = (ang + anglist[dastrum.ID])
      dastrum.x = ((640 + (FlxMath.fastSin(((ang / 180) * Math.PI)) * r)) - (dastrum.width / 2))
      dastrum.y = ((360 - (FlxMath.fastCos(((ang / 180) * Math.PI)) * r)) - (dastrum.height / 2))
    elseif (dastrum.spec == (-1)) then
      ang = 0
      if (Conductor.songPosition >= 86400) then
        ang = ((Conductor.songPosition / 150) * 180)
      end
      dastrum.angle = ang
      dastrum.x = ((640 + ((FlxMath.fastSin(((ang / 180) * Math.PI)) * r) / 3)) - (dastrum.width / 2))
      dastrum.y = ((360 - ((FlxMath.fastCos(((ang / 180) * Math.PI)) * r) / 3)) - (dastrum.height / 2))
    elseif (dastrum.spec == (-2)) then
      local x = 190
      local y = 360
      local w = (dastrum.width * 0.7)
      local h = (dastrum.height * 0.7)
      ang = 0
      if (Conductor.songPosition < 76800) then
        x = (190 - ((((190 + dastrum.width)) * ((76800 - Conductor.songPosition))) / 300))
      elseif (Conductor.songPosition >= 87000) then
        dastrum.mustBeKilled = true
      elseif (Conductor.songPosition >= 86700) then
        x = (190 - ((((190 + dastrum.width)) * ((Conductor.songPosition - 86700))) / 300))
      else
        if (H.mod(Conductor.songPosition, 1200) < 200) then
          ang = (((H.mod(Conductor.songPosition, 1200)) / 200) * 180)
        end
      end
      local abc = NoteObject.triangles((x - (w / 2)), (y - (h / 2)), (200 / 0.7), w, h, ang, 0, 0, 240, 360, (200 / 0.7))
      dastrum:render(abc[0], abc[1])
    end
  elseif (((Conductor.songPosition > 96000) and (Conductor.songPosition < 116000)) and (dastrum.spec < 2)) then
    local bang = 0
    if (Conductor.songPosition >= 105600) then
      bang = ((Conductor.songPosition / 1200) * 360)
    elseif (Conductor.songPosition >= 96000) then
      bang = ((Conductor.songPosition / 2400) * 360)
    end
    if (dastrum.spec == 0) then
      if (dastrum.player == 1) then
        dastrum.mustBeKilled = true
      end
      local ang
      if (H.mod(Conductor.songPosition, 300) < 50) then
        ang = (((((Math.floor((Conductor.songPosition / 300)) - 1) + ((H.mod(Conductor.songPosition, 300)) / 50))) * 380) / 16)
      else
        ang = ((Math.floor((Conductor.songPosition / 300)) * 380) / 16)
      end
      local x = (640 - ((dastrum.width * 0.7) / 2))
      local y = (360 - ((dastrum.height * 0.7) / 2))
      local sw3 = dastrum.ID
      if sw3 == 0 then
        x = x - (300)
      elseif sw3 == 1 then
        y = y + (300)
      elseif sw3 == 2 then
        y = y - (300)
      elseif sw3 == 3 then
        x = x + (300)
      end
      local w = (dastrum.width * 0.7)
      local h = (dastrum.height * 0.7)
      local ppp = 45
      if (Conductor.songPosition < 96100) then
        ppp = ((((Conductor.songPosition - 96000)) * 45) / 100)
        dastrum.alpha = (1 - (((Conductor.songPosition - 96000)) / 200))
      end
      local abc = NoteObject.multiTriangles(x, y, (200 / 0.7), w, h, H.arr({[0]=0, ppp, 0}, 3), H.arr({[0]=0, 0, bang}, 3), H.arr({[0]=ang, 0, 0}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7)}, 3))
      dastrum.z = NoteObject.multiWorldSpin((x + ((dastrum.width * 0.7) / 2)), ((y + 260) - ((dastrum.height * 0.7) / 2)), (200 / 0.7), H.arr({[0]=0, ppp, 0}, 3), H.arr({[0]=0, 0, bang}, 3), H.arr({[0]=ang, 0, 0}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7)}, 3))[1][0]
      dastrum:render(abc[0], abc[1])
    elseif (dastrum.spec == (-1)) then
      if (dastrum.player == 1) then
        dastrum.mustBeKilled = true
      end
      local ang = ((((Conductor.songPosition - 96000)) * 45) / 100)
      local x = (640 - ((dastrum.width * 0.7) / 2))
      local y = (260 - ((dastrum.height * 0.7) / 2))
      local w = (dastrum.width * 0.7)
      local h = (dastrum.height * 0.7)
      local ppp = 45
      if (Conductor.songPosition < 96100) then
        ppp = (Conductor.songPosition - 96000)
        dastrum.alpha = (1 - (((Conductor.songPosition - 96000)) / 200))
      end
      local abc = NoteObject.multiTriangles(x, y, (200 / 0.7), w, h, H.arr({[0]=0, ppp, 0}, 3), H.arr({[0]=0, 0, bang}, 3), H.arr({[0]=ang, 0, 0}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7)}, 3))
      dastrum.z = NoteObject.multiWorldSpin((x + ((dastrum.width * 0.7) / 2)), ((y + 260) - ((dastrum.height * 0.7) / 2)), (200 / 0.7), H.arr({[0]=0, ppp, 0}, 3), H.arr({[0]=0, 0, bang}, 3), H.arr({[0]=ang, 0, 0}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7)}, 3))[1][0]
      dastrum:render(abc[0], abc[1])
    else
      if (Conductor.songPosition < 96100) then
        dastrum.alpha = (((Conductor.songPosition - 96000)) / 100)
      else
        dastrum.alpha = 1
      end
      dastrum.wy = NoteObject.toWorld(640, (FlxG.save.data.downscroll and ((450 + (Note.noteHeight[dastrum.ID] / 2))) or ((150 + (Note.noteHeight[dastrum.ID] / 2)))))[1]
      if (((((((Conductor.songPosition >= 96000) and (Conductor.songPosition < 100800)) and (dastrum.player == 0))) or ((((Conductor.songPosition >= 100800) and (Conductor.songPosition < 105600)) and (dastrum.player == 1)))) or ((((Conductor.songPosition >= 105600) and (Conductor.songPosition < 110400)) and (dastrum.player == 0)))) or ((((Conductor.songPosition >= 110400) and (Conductor.songPosition < 115200)) and (dastrum.player == 1)))) then
        local x = ((H.mod(Conductor.songPosition, 300)) / 50)
        dastrum.wy = dastrum.wy + ((((((((-x) * x) + (6 * x))) * 100) / 6.3) * ((FlxG.save.data.downscroll and 1 or (-1)))))
      end
      local cx = NoteObject.toWorld(((dastrum.player == 1) and 1040 or 240), 360)[0]
      local dx = (160 * ((dastrum.ID - 1.5)))
      dastrum.wx = (640 + (FlxMath.fastCos(((bang / 180) * Math.PI)) * ((cx - 640))))
      dastrum.wx = dastrum.wx + (dx)
      dastrum.z = ((200 / 0.7) + (FlxMath.fastSin(((bang / 180) * Math.PI)) * (((dastrum.player == 1) and 100 or (-100)))))
      dastrum:scaleW()
    end
    if (Conductor.songPosition >= 115200) then
      dastrum.alpha = (((115300 - Conductor.songPosition)) / 100)
      if (dastrum.spec < 1) then
        dastrum.alpha = dastrum.alpha * ((-1))
      end
      if (Conductor.songPosition >= 115300) then
        dastrum.mustBeKilled = true
      end
    end
  elseif ((((Conductor.songPosition > 112800) and (Conductor.songPosition < 140000)) and (dastrum.spec > 1)) and (dastrum.spec < 5)) then
    if (dastrum.spec < 4) then
      if (Conductor.songPosition > 134300) then
        dastrum.alpha = (((134400 - Conductor.songPosition)) / 100)
        if (Conductor.songPosition > 134400) then
          dastrum.mustBeKilled = true
        end
      end
      local tx = H.mod(Conductor.songPosition, 300)
      local x = ((((tx >= 150) and (tx - 300) or tx)) / 50)
      dastrum.z = ((((((((-0.1) * x) * x) * x) + (0.233333333333 * x))) * 100) + 200)
      if (tx < 150) then
        dastrum.z = dastrum.z + (400)
      end
      if (Conductor.songPosition < 115200) then
        dastrum.z = dastrum.z + ((Math.floor((((115200 - Conductor.songPosition)) / 1200)) * 1600))
      end
      dastrum.wx = NoteObject.toWorld(((H.tern((dastrum.player == 1), function() return PlayMoving.poxlist[dastrum.ID] end, function() return PlayMoving.oxlist[dastrum.ID] end)) + (Note.noteWidth[dastrum.ID] / 2)), 360)[0]
      dastrum.wy = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and 550 or 50)) + (Note.noteHeight[dastrum.ID] / 2)))[1]
      if (Conductor.songPosition > 124800) then
        if (H.mod(Conductor.songPosition, 300) <= 150) then
          local diff = (100 * FlxMath.fastCos((((H.mod(Conductor.songPosition, 150)) / 300) * Math.PI)))
          local sw4 = dastrum.ID
          if sw4 == 0 then
            dastrum.wx = dastrum.wx - (diff)
          elseif sw4 == 1 then
            dastrum.wy = dastrum.wy + (diff)
          elseif sw4 == 2 then
            dastrum.wy = dastrum.wy - (diff)
          elseif sw4 == 3 then
            dastrum.wx = dastrum.wx + (diff)
          end
        end
      end
      dastrum.z = dastrum.z + ((400 * ((1 - (H.mod(Math.floor((Conductor.songPosition / 300)), 2))))))
      if ((dastrum.player == 1) and (H.mod(Conductor.songPosition, 1200) >= 600)) then
        dastrum.z = dastrum.z + (800)
      end
      if ((dastrum.player == 0) and (H.mod(Conductor.songPosition, 1200) < 600)) then
        dastrum.z = dastrum.z + (800)
      end
      dastrum.z = dastrum.z + (((((dastrum.spec - 2)) * 1600) - 200))
      dastrum:scaleW()
    elseif (dastrum.spec == 4) then
      dastrum.alpha = 0.2
      if (Conductor.songPosition > 134300) then
        dastrum.alpha = (((134400 - Conductor.songPosition)) / 500)
        if (Conductor.songPosition > 134400) then
          dastrum.mustBeKilled = true
        end
      end
      dastrum.wy = 360
      dastrum.wx = (640 + (250 * FlxMath.fastCos(((Conductor.songPosition / 300) * Math.PI))))
      dastrum.z = ((200 / 0.7) - (100 * FlxMath.fastSin(((Conductor.songPosition / 300) * Math.PI))))
      dastrum:scaleW()
    end
  elseif (((Conductor.songPosition > 134300) and (Conductor.songPosition < 154500)) and (((dastrum.spec <= 1) or (dastrum.spec == 5)))) then
    if (dastrum.spec == 0) then
      if (Conductor.songPosition < 134400) then
        dastrum.alpha = (((Conductor.songPosition - 134300)) / 100)
      elseif (Conductor.songPosition >= 153600) then
        dastrum.alpha = (((153700 - Conductor.songPosition)) / 100)
        if (Conductor.songPosition >= 153700) then
          dastrum.mustBeKilled = true
        end
      else
        dastrum.alpha = 1
      end
      local x = (280 + (dastrum.ID * 240))
      local y = 600
      local w = dastrum.width
      local h = dastrum.height
      if (dastrum.animation.curAnim.name == "confirm") then
        w = w * ((238 / 157))
        h = h * ((235 / 154))
      end
      local abc = NoteObject.triangles((x - (w / 2)), (y - (h / 2)), 250, w, h, (-45), 0, 0, x, 600, 250, false)
      dastrum.z = 250
      dastrum:render(abc[0], abc[1])
      dastrum.z = 99999
    else
      if (Conductor.songPosition < 134400) then
        dastrum.alpha = (((Conductor.songPosition - 134300)) / 1000)
      elseif (Conductor.songPosition >= 153600) then
        dastrum.alpha = (((153700 - Conductor.songPosition)) / 1000)
        if (Conductor.songPosition >= 153700) then
          dastrum.mustBeKilled = true
        end
      else
        dastrum.alpha = 0.1
      end
      dastrum.z = 250
      dastrum.wx = (340 + (FlxMath.fastCos(((Conductor.songPosition / 600) * Math.PI)) * 200))
      dastrum.wy = (400 + (FlxMath.fastSin(((Conductor.songPosition / 600) * Math.PI)) * 200))
      if (dastrum.spec == 5) then
        dastrum.wx = (940 - (FlxMath.fastCos(((Conductor.songPosition / 600) * Math.PI)) * 200))
      end
      dastrum:scaleW()
    end
  elseif ((Conductor.songPosition > 153500) and (dastrum.spec == 2)) then
    if (Conductor.songPosition < 153600) then
      dastrum.alpha = (((Conductor.songPosition - 153500)) / 100)
    elseif (Conductor.songPosition >= 172800) then
      dastrum.alpha = (((172900 - Conductor.songPosition)) / 100)
      if (Conductor.songPosition >= 172900) then
        dastrum.mustBeKilled = true
      end
    else
      dastrum.alpha = 1
    end
    local ang = (((Conductor.songPosition / 2400)) * 360)
    local anglist = H.arr({[0]=(-90), 180, 0, 90}, 4)
    local dis = 300
    local x = ((640 + (FlxMath.fastSin(((anglist[dastrum.ID] / 180) * Math.PI)) * dis)) - (dastrum.width * 0.35))
    local y = ((360 - (FlxMath.fastCos(((anglist[dastrum.ID] / 180) * Math.PI)) * dis)) - (dastrum.height * 0.35))
    local w = (dastrum.width * 0.7)
    local h = (dastrum.height * 0.7)
    local z = (200 + (360 * FlxMath.fastSin((Math.PI / 12))))
    if (dastrum.animation.curAnim.name == "confirm") then
      x = x - (((((238 - 157)) / 2) * 0.7))
      y = y - (((((235 - 154)) / 2) * 0.7))
      w = w * ((238 / 157))
      h = h * ((235 / 154))
    end
    local abc = NoteObject.multiTriangles(x, y, z, w, h, H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))
    dastrum:render(abc[0], abc[1])
  elseif ((Conductor.songPosition > 172700) and (dastrum.spec == 0)) then
    if (Conductor.songPosition < 72800) then
      dastrum.alpha = (((Conductor.songPosition - 172700)) / 100)
    else
      dastrum.alpha = 1
    end
    dastrum.wx = 640
    dastrum.wy = 360
    dastrum.z = 1000
    dastrum:scaleW()
  end
end
function mPeace.show(daNote)
  if (((daNote.strumTime >= 115200) and (((daNote.strumTime < 134400) or (((daNote.strumTime < 134500) and daNote.mustPress))))) and (daNote.spec == 0)) then
    return ((daNote.strumTime - Conductor.songPosition) > 1500)
  else
    return false
  end
end
function mPeace.kill(daNote)
  if ((daNote.strumTime < 57525) or (((daNote.strumTime < 57600) and daNote.mustPress))) then
    return true
  elseif ((daNote.strumTime >= 57600) and (((daNote.strumTime < 76500) or (((daNote.strumTime < 76800) and daNote.mustPress))))) then
    return ((Conductor.songPosition - daNote.strumTime) > 1000)
  elseif ((daNote.strumTime >= 76800) and (daNote.strumTime < 96000)) then
    if (daNote.spec == 1) then
      return true
    else
      return ((((daNote.y > FlxG.height) or (daNote.y < (-daNote.height))) or (daNote.x > FlxG.width)) or (daNote.x < (-daNote.width)))
    end
  elseif (((daNote.strumTime >= 96000) and (daNote.strumTime <= 115050)) and (daNote.spec ~= 0)) then
    return true
  end
  if ((daNote.strumTime >= 115200) and (((daNote.strumTime < 134400) or (((daNote.strumTime < 134500) and daNote.mustPress))))) then
    if (daNote.spec == 0) then
      local dood = ((Conductor.songPosition - daNote.strumTime) > 1000)
      if dood then
        PlayState.playstate:destroyObject(daNote.clones[0])
      end
      return dood
    else
      return true
    end
  else
    if FlxG.save.data.downscroll then
      return (daNote.y > FlxG.height)
    else
      return (daNote.y < (-daNote.height))
    end
  end
end
function mPeace.ongood(daNote)
  if ((((PlayState.storyDifficulty ~= 0) and (daNote.strumTime >= 115200)) and (((daNote.strumTime < 134400) or (((daNote.strumTime < 134500) and daNote.mustPress))))) and (daNote.spec == 0)) then
    PlayState.playstate:destroyObject(daNote.clones[0])
  elseif ((daNote.strumTime >= 172800) and (not daNote.mustPress)) then
    PlayState.playstate:changeHealth((-0.023))
  end
end
function mPeace.clone(daNote)
  if (((daNote.strumTime >= 115200) and (((daNote.strumTime < 134400) or (((daNote.strumTime < 134500) and daNote.mustPress))))) and (daNote.spec == 0)) then
    local clone = Note.new(daNote.strumTime, daNote.noteData, daNote.prevNote, daNote.synced, daNote.isSustainNote, daNote.isEnd)
    clone.scrollFactor:set()
    clone.visible = false
    clone.isClone = true
    daNote.clones:push(clone)
    PlayState.playstate:addObject(clone)
  end
end
function mPeace.special(state)
  if ((Conductor.songPosition >= 38100) and (mPeace.generated < 1)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 0)
      ar.alpha = 0
    end
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 1)
      ar.alpha = 0
    end
    mPeace.generated = 1
  end
  if ((Conductor.songPosition >= 57400) and (mPeace.generated < 2)) then
    for i = 0, (4) - 1 do
      state:generateStaticArrow(1, i, "null", 2)
    end
    mPeace.generated = 2
  end
  if ((Conductor.songPosition >= 76500) and (mPeace.generated < 3)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 0)
      ar.y = (-200)
    end
    local ar = state:generateStaticArrow(1, 2, "null", (-1))
    ar.y = (-200)
    ar = state:generateStaticArrow(0, 0, "null", (-2))
    ar.y = (-200)
    mPeace.generated = 3
  end
  if ((Conductor.songPosition > 96000) and (mPeace.generated < 4)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(0, i, "null", 0)
      ar.y = (-200)
      ar = state:generateStaticArrow(0, i, "null", 1)
      ar.alpha = 0
      ar = state:generateStaticArrow(1, i, "null", 1)
      ar.alpha = 0
    end
    local ar = state:generateStaticArrow(0, 2, "null", (-1))
    ar.y = (-200)
    mPeace.generated = 4
  end
  if ((Conductor.songPosition > 112800) and (mPeace.generated < 5)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(0, i, "null", 2)
      ar.y = (-200)
      ar = state:generateStaticArrow(1, i, "null", 2)
      ar.y = (-200)
      ar = state:generateStaticArrow(0, i, "null", 3)
      ar.y = (-200)
      ar = state:generateStaticArrow(1, i, "null", 3)
      ar.y = (-200)
      ar = state:generateStaticArrow(1, i, "null", 4)
      ar.alpha = 0
    end
    mPeace.generated = 5
  end
  if ((Conductor.songPosition > 134300) and (mPeace.generated < 6)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 0)
      ar.alpha = 0
      ar = state:generateStaticArrow(1, i, "null", 1)
      ar.alpha = 0
      ar = state:generateStaticArrow(1, i, "null", 5)
      ar.alpha = 0
    end
    mPeace.generated = 6
  end
  if ((Conductor.songPosition > 153500) and (mPeace.generated < 7)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 2)
      ar.alpha = 0
    end
    mPeace.generated = 7
  end
  if ((Conductor.songPosition > 172700) and (mPeace.generated < 8)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(0, i, "null", 0)
      ar.alpha = 0
    end
    mPeace.generated = 8
  end
end
function mPeace.beatHit(curBeat)
  if (curBeat == 319) then
    PlayState.playstate.dad:playAnim("singPOSE1", true)
  end
  if (curBeat == 336) then
    PlayState.playstate.dad:playAnim("singPOSE2", true)
  end
  if (curBeat == 368) then
    PlayState.playstate.dad:playAnim("singPOSE2", true)
  end
  if (curBeat == 383) then
    PlayState.playstate.dad:playAnim("singPOSE1", true)
  end
end

rPeace = H.class(RenderPath)
function rPeace:start(head, tail)
  local uvt = H.arr({[0]=0, head, 1, head, 0, tail, 1, tail}, 8)
  local sw1 = self.mode
  if sw1 == 0 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local y1 = (360 + (FlxMath.fastSin(((((Conductor.songPosition + (((self.par[4] + head)) * Conductor.stepCrochet))) / 1200) * Math.PI)) * 200))
    local x1 = ((100 + (self.par[3] * 360)) + (FlxMath.fastCos(((stime / 1200) * Math.PI)) * 100))
    local z1 = (((stime - Conductor.songPosition)) * 2.5)
    local y2 = (360 + (FlxMath.fastSin(((((Conductor.songPosition + (((self.par[4] + tail)) * Conductor.stepCrochet))) / 1200) * Math.PI)) * 200))
    local x2 = ((100 + (self.par[3] * 360)) + (FlxMath.fastCos(((etime / 1200) * Math.PI)) * 100))
    local z2 = (((etime - Conductor.songPosition)) * 2.5)
    local p0 = NoteObject.toScreen((x1 - self.par[2]), y1, z1)
    local p1 = NoteObject.toScreen((x1 + self.par[2]), y1, z1)
    local p2 = NoteObject.toScreen((x2 - self.par[2]), y2, z2)
    local p3 = NoteObject.toScreen((x2 + self.par[2]), y2, z2)
    if (z1 < 0) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 1 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    if (self.par[4] == 0) then
      local x = (280 + (self.par[3] * 240))
      local y = (600 + ((((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * FlxMath.squareRootOfTwo))
      local y2 = (600 + ((((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * FlxMath.squareRootOfTwo))
      local p0 = NoteObject.worldSpin((x - (self.par[2] / 2)), y, 250, (-45), 0, 0, x, 600, 250, false)
      local p1 = NoteObject.worldSpin((x + (self.par[2] / 2)), y, 250, (-45), 0, 0, x, 600, 250, false)
      local p2 = NoteObject.worldSpin((x - (self.par[2] / 2)), y2, 250, (-45), 0, 0, x, 600, 250, false)
      local p3 = NoteObject.worldSpin((x + (self.par[2] / 2)), y2, 250, (-45), 0, 0, x, 600, 250, false)
      if (p0[1][0] < 0) then
        return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
      end
      return H.arr({[0]=H.arr({[0]=p0[0][0], p0[0][1], p1[0][0], p1[0][1], p2[0][0], p2[0][1], p3[0][0], p3[0][1]}, 8), uvt}, 2)
    else
      local z = (250 - (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      local x = (640 + (FlxMath.fastCos(((stime / 600) * Math.PI)) * 500))
      local y = ((400 + (FlxMath.fastSin(((stime / 600) * Math.PI)) * 200)) + (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      local z2 = (250 - (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      local x2 = (640 + (FlxMath.fastCos(((etime / 600) * Math.PI)) * 500))
      local y2 = ((400 + (FlxMath.fastSin(((stime / 600) * Math.PI)) * 200)) + (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      if (stime >= 134400) then
        x = (340 + (FlxMath.fastCos(((stime / 600) * Math.PI)) * 200))
        x2 = (340 + (FlxMath.fastCos(((etime / 600) * Math.PI)) * 200))
        if (self.par[4] == 2) then
          x = (940 - (FlxMath.fastCos(((stime / 600) * Math.PI)) * 200))
          x2 = (940 - (FlxMath.fastCos(((etime / 600) * Math.PI)) * 200))
        end
      elseif (stime >= 48000) then
        x = (640 + (FlxMath.fastCos(((stime / 600) * Math.PI)) * 500))
        y = ((400 + (FlxMath.fastSin(((stime / 300) * Math.PI)) * 200)) + (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
        x2 = (640 + (FlxMath.fastCos(((etime / 600) * Math.PI)) * 500))
        y2 = ((400 + (FlxMath.fastSin(((etime / 300) * Math.PI)) * 200)) + (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      end
      local p0 = NoteObject.toScreen((x - self.par[2]), y, z)
      local p1 = NoteObject.toScreen((x + self.par[2]), y, z)
      local p2 = NoteObject.toScreen((x2 - self.par[2]), y2, z2)
      local p3 = NoteObject.toScreen((x2 + self.par[2]), y2, z2)
      if (z < 0) then
        return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
      end
      return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
    end
  elseif sw1 == 2 then
    if (self.par[0] == 0) then
      local wid = self.par[2]
      local hi = self.par[3]
      if self.isSplash then
        wid = wid * (2)
        hi = hi * (2)
      end
      local sumang = (wid / ((640 * Math.PI)))
      local sang = (self.par[4] - (sumang * ((0.5 - head))))
      sang = H.mod(sang, 1)
      local eang = (self.par[4] - (sumang * ((0.5 - tail))))
      eang = H.mod(eang, 1)
      if (eang < sang) then
        eang = eang + (1)
      end
      local y = (((FlxG.save.data.downscroll and 720 or 0)) + ((((Conductor.songPosition - self.par[1])) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))))
      if self.isSplash then
        y = ((FlxG.save.data.downscroll and 720 or 0))
      end
      local x1 = (640 - (640 * FlxMath.fastCos((sang * Math.PI))))
      local x2 = (640 - (640 * FlxMath.fastCos((eang * Math.PI))))
      local z1 = (200 + (300 * FlxMath.fastSin((sang * Math.PI))))
      local z2 = (200 + (300 * FlxMath.fastSin((eang * Math.PI))))
      local p0 = NoteObject.toScreen(x1, (y - (hi / 2)), z1)
      local p1 = NoteObject.toScreen(x2, (y - (hi / 2)), z2)
      local p2 = NoteObject.toScreen(x1, (y + (hi / 2)), z1)
      local p3 = NoteObject.toScreen(x2, (y + (hi / 2)), z2)
      uvt = H.arr({[0]=head, 0, (200 / z1), tail, 0, (200 / z2), head, 1, (200 / z1), tail, 1, (200 / z2)}, 12)
      return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
    elseif (self.par[0] == 1) then
      local sumang = (self.par[3] / ((640 * Math.PI)))
      local sang = (self.par[4] - (sumang * ((0.5 - head))))
      sang = H.mod(sang, 1)
      local eang = (self.par[4] - (sumang * ((0.5 - tail))))
      eang = H.mod(eang, 1)
      if (eang < sang) then
        eang = eang + (1)
      end
      local y1 = (((FlxG.save.data.downscroll and 720 or 0)) + ((((Conductor.songPosition - self.par[1])) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))))
      local y2 = (((FlxG.save.data.downscroll and 720 or 0)) + ((((Conductor.songPosition - self.par[2])) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))))
      local shead = 0
      if (self.par[5] == 1) then
        shead = (((Conductor.songPosition - self.par[1])) / ((self.par[2] - self.par[1])))
        y1 = (FlxG.save.data.downscroll and 550 or 50)
        if (((FlxG.save.data.downscroll and (y2 > y1))) or (((not FlxG.save.data.downscroll) and (y2 < y1)))) then
          return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
        end
      end
      local x1 = (640 - (640 * FlxMath.fastCos((sang * Math.PI))))
      local x2 = (640 - (640 * FlxMath.fastCos((eang * Math.PI))))
      local z1 = (200 + (300 * FlxMath.fastSin((sang * Math.PI))))
      local z2 = (200 + (300 * FlxMath.fastSin((eang * Math.PI))))
      local p0 = NoteObject.toScreen(x1, y1, z1)
      local p1 = NoteObject.toScreen(x2, y1, z2)
      local p2 = NoteObject.toScreen(x1, y2, z1)
      local p3 = NoteObject.toScreen(x2, y2, z2)
      uvt = H.arr({[0]=head, shead, (200 / z1), tail, shead, (200 / z2), head, 1, (200 / z1), tail, 1, (200 / z2)}, 12)
      return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
    elseif (self.par[0] == 2) then
      local wid = self.par[2]
      local hi = self.par[3]
      if (self.par[1] == 1) then
        wid = wid * (((238 / 157)))
        hi = hi * (((235 / 154)))
      end
      local sumang = (wid / ((640 * Math.PI)))
      local sang = (self.par[4] - (sumang * ((0.5 - head))))
      sang = H.mod(sang, 1)
      local eang = (self.par[4] - (sumang * ((0.5 - tail))))
      eang = H.mod(eang, 1)
      if (eang < sang) then
        eang = eang + (1)
      end
      local y = (FlxG.save.data.downscroll and 720 or 0)
      if (Conductor.songPosition < 57600) then
        y = y + ((((57600 - Conductor.songPosition)) * ((FlxG.save.data.downscroll and 2 or (-2)))))
      end
      if (Conductor.songPosition >= 76800) then
        y = y + ((((Conductor.songPosition - 76800)) * ((FlxG.save.data.downscroll and 2 or (-2)))))
      end
      local x1 = (640 - (640 * FlxMath.fastCos((sang * Math.PI))))
      local x2 = (640 - (640 * FlxMath.fastCos((eang * Math.PI))))
      local z1 = (200 + (300 * FlxMath.fastSin((sang * Math.PI))))
      local z2 = (200 + (300 * FlxMath.fastSin((eang * Math.PI))))
      local p0 = NoteObject.toScreen(x1, (y - (hi / 2)), z1)
      local p1 = NoteObject.toScreen(x2, (y - (hi / 2)), z2)
      local p2 = NoteObject.toScreen(x1, (y + (hi / 2)), z1)
      local p3 = NoteObject.toScreen(x2, (y + (hi / 2)), z2)
      uvt = H.arr({[0]=head, 0, (200 / z1), tail, 0, (200 / z2), head, 1, (200 / z1), tail, 1, (200 / z2)}, 12)
      return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
    end
  elseif sw1 == 3 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local sorder = (self.par[6] + head)
    local eorder = (self.par[6] + tail)
    local x = NoteObject.toWorld(((H.tern((self.par[4] == 1), function() return PlayMoving.poxlist[Std.int(self.par[3])] end, function() return PlayMoving.oxlist[Std.int(self.par[3])] end)) + (Note.noteWidth[Std.int(self.par[3])] / 2)), 360)[0]
    local y = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and 550 or 50)) + (Note.noteHeight[Std.int(self.par[3])] / 2)))[1]
    local y1 = (y + ((((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / ((FlxG.save.data.downscroll and 0.7 or (-0.7)))))
    local y2 = (y + ((((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / ((FlxG.save.data.downscroll and 0.7 or (-0.7)))))
    local x1 = x
    local x2 = x
    if (Conductor.songPosition > 124800) then
      if (Conductor.songPosition < etime) then
        local slen = (sorder / self.par[7])
        local elen = (eorder / self.par[7])
        if (Conductor.songPosition > (stime - ((sorder * 300) / 4))) then
          slen = (((sorder - ((((Conductor.songPosition - stime) + ((sorder * 300) / 4))) / ((300 / 4))))) / self.par[7])
          elen = (((eorder - ((((Conductor.songPosition - stime) + ((sorder * 300) / 4))) / ((300 / 4))))) / self.par[7])
        end
        local sdiff = (100 * FlxMath.fastSin((((H.mod((((Conductor.songPosition + 150) - (150 * slen))), 300)) / 300) * Math.PI)))
        local ediff = (100 * FlxMath.fastSin((((H.mod((((Conductor.songPosition + 150) - (150 * elen))), 300)) / 300) * Math.PI)))
        if (((H.mod(Conductor.songPosition, 300)) / 300) >= (((slen + 1)) / 2)) then
          sdiff = 0
        end
        if (((H.mod(Conductor.songPosition, 300)) / 300) >= (((elen + 1)) / 2)) then
          ediff = 0
        end
        local sw2 = self.par[3]
        if sw2 == 0 then
          x1 = x1 - (sdiff)
          x2 = x2 - (ediff)
        elseif sw2 == 1 then
          y1 = y1 + (sdiff)
          y2 = y2 + (ediff)
        elseif sw2 == 2 then
          y1 = y1 - (sdiff)
          y2 = y2 - (ediff)
        elseif sw2 == 3 then
          x1 = x1 + (sdiff)
          x2 = x2 + (ediff)
        end
      elseif (H.mod(Conductor.songPosition, 300) <= 150) then
        local diff = (100 * FlxMath.fastCos((((H.mod(Conductor.songPosition, 150)) / 300) * Math.PI)))
        local sw3 = self.par[3]
        if sw3 == 0 then
          x1 = x1 - (diff)
          x2 = x2 - (diff)
        elseif sw3 == 1 then
          y1 = y1 + (diff)
          y2 = y2 + (diff)
        elseif sw3 == 2 then
          y1 = y1 - (diff)
          y2 = y2 - (diff)
        elseif sw3 == 3 then
          x1 = x1 + (diff)
          x2 = x2 + (diff)
        end
      end
    end
    local p0 = NoteObject.toScreen((x1 - (self.par[2] / 2)), y1, self.par[5])
    local p1 = NoteObject.toScreen((x1 + (self.par[2] / 2)), y1, self.par[5])
    local p2 = NoteObject.toScreen((x2 - (self.par[2] / 2)), y2, self.par[5])
    local p3 = NoteObject.toScreen((x2 + (self.par[2] / 2)), y2, self.par[5])
    if (self.par[5] < 0) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 4 then
    local ang = (((Conductor.songPosition / 2400)) * 360)
    local tael = tail
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local sdis = (300 + ((((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2))
    local edis = (300 + ((((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 2))
    if (sdis < 0) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    if (edis < 0) then
      tael = (head + (((sdis) / ((sdis - edis))) * ((tail - head))))
      edis = 0
    end
    local x1 = ((640 - ((FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * sdis))
    local y1 = ((360 - ((FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) - (FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * sdis))
    local x2 = ((640 + ((FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * sdis))
    local y2 = ((360 + ((FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) - (FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * sdis))
    local x3 = ((640 - ((FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * edis))
    local y3 = ((360 - ((FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) - (FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * edis))
    local x4 = ((640 + ((FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * edis))
    local y4 = ((360 + ((FlxMath.fastSin(((self.par[3] / 180) * Math.PI)) * self.par[2]) / 2)) - (FlxMath.fastCos(((self.par[3] / 180) * Math.PI)) * edis))
    local z = (200 + (360 * FlxMath.fastSin((Math.PI / 12))))
    local p0 = NoteObject.multiWorldSpin(x1, y1, z, H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))[0]
    local p1 = NoteObject.multiWorldSpin(x2, y2, z, H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))[0]
    local p2 = NoteObject.multiWorldSpin(x3, y3, z, H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))[0]
    local p3 = NoteObject.multiWorldSpin(x4, y4, z, H.arr({[0]=0, (-15), 0}, 3), H.arr({[0]=0, 0, 0}, 3), H.arr({[0]=ang, 0, (-ang)}, 3), H.arr({[0]=640, 640, 640}, 3), H.arr({[0]=360, 360, 360}, 3), H.arr({[0]=z, z, z}, 3))[0]
    uvt = H.arr({[0]=0, head, 1, head, 0, tael, 1, tael}, 8)
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 5 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local sz = (1000 - ((100 * ((stime - Conductor.songPosition))) / 300))
    local sdis = ((((stime - Conductor.songPosition)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 4)
    local sang = (((stime - Conductor.songPosition)) / 600)
    local ez = (1000 - ((100 * ((stime - Conductor.songPosition))) / 300))
    local edis = ((((etime - Conductor.songPosition)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) / 4)
    local eang = (((etime - Conductor.songPosition)) / 600)
    local x1 = ((640 - ((FlxMath.fastSin((sang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastCos((sang * Math.PI)) * sdis))
    local y1 = ((360 + ((FlxMath.fastCos((sang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin((sang * Math.PI)) * sdis))
    local x2 = ((640 + ((FlxMath.fastSin((sang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastCos((sang * Math.PI)) * sdis))
    local y2 = ((360 - ((FlxMath.fastCos((sang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin((sang * Math.PI)) * sdis))
    local x3 = ((640 - ((FlxMath.fastSin((eang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastCos((eang * Math.PI)) * edis))
    local y3 = ((360 + ((FlxMath.fastCos((eang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin((eang * Math.PI)) * edis))
    local x4 = ((640 + ((FlxMath.fastSin((eang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastCos((eang * Math.PI)) * edis))
    local y4 = ((360 - ((FlxMath.fastCos((eang * Math.PI)) * self.par[2]) / 2)) + (FlxMath.fastSin((eang * Math.PI)) * edis))
    local p0 = NoteObject.toScreen(x1, y1, sz)
    local p1 = NoteObject.toScreen(x2, y2, sz)
    local p2 = NoteObject.toScreen(x3, y3, ez)
    local p3 = NoteObject.toScreen(x4, y4, ez)
    if (ez < 0) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  end
  return nil
end

local M = mPeace

local S = {
    ready = false, disabled = false, mode = 'lua',
    W = 1280, H = 720, stepMs = 0, nextId = 0, notes = {}, strums = {}, extras = {}, objs = {},
    nExtra = 0, nObj = 0, hxOK = false, filterOn = false, warmLeft = 0, shaderFrames = 0, shaderChecked = false, hxFails = 0, assignBad = 0,
    laneX = {[0] = {}, [1] = {}}, baseFw = {}, baseFh = {}, hideOpp = false, camOn = false, pendingExtras = {},
}
local Pt = {}; Pt.__index = Pt
function Pt.new(x, y) return setmetatable({x = x or 0, y = y or 0}, Pt) end
function Pt:set(x, y) self.x = x or 0; self.y = y or 0; return self end

local Anim = {}; Anim.__index = Anim
function Anim.new(o) return setmetatable({curAnim = {name = 'scroll'}, o = o}, Anim) end
function Anim:play(n, force)
    if self.curAnim.name ~= n then self.curAnim.name = n; self.o.animDirty = n end
end

local Obj = {}; Obj.__index = Obj
function Obj.new(kind)
    return setmetatable({
        kind = kind or 'obj',
        x = 0, y = 0, z = 200 / 0.7, wx = 0, wy = 0, strumTime = 1.7976931348623157e308,
        isEnd = false, spec = 0, width = 157, height = 154, frameWidth = 157, frameHeight = 154, ow = 157, oh = 154,
        scale = Pt.new(1, 1), offset = Pt.new(0, 0), scrollFactor = Pt.new(1, 1),
        alpha = 1, angle = 0, visible = true, active = true, animation = nil,
        rendermode = 0, renderer = nil, verticles = nil, uvtData = nil, flat = nil, offsetWhenDraw = true,
        clones = H.oarr({}, 0), isClone = false, mustPress = false, noteData = 0, canBeHit = false, tooLate = false,
        wasGoodHit = false, synced = false, sustainLength = 0, isSustainNote = false, isLastSustain = false, sustainOrder = 0,
        player = 0, ID = 0, mustBeKilled = false, lastGraphic = '', inited = false,
        prevNote = {wasGoodHit = false}, c = {}, virtual = false, dead = false,
    }, Obj)
end
function Obj:setGraphicSize(w, h)
    if h == nil then h = 0 end
    if w <= 0 and h <= 0 then return end
    local sx = w / self.frameWidth; local sy = h / self.frameHeight
    self.scale:set(sx, sy)
    if w <= 0 then self.scale.x = sy
    elseif h <= 0 then self.scale.y = sx end
end
function Obj:updateHitbox()
    self.width = math.abs(self.scale.x) * self.frameWidth
    self.height = math.abs(self.scale.y) * self.frameHeight
    self.offset:set(-0.5 * (self.width - self.frameWidth), -0.5 * (self.height - self.frameHeight))
end
function Obj:render(over, ouvt)
    if self.kind == 'strum' then
        if not self.inited then
            self.scale:set(1, 1)
            if self.animation.curAnim.name == 'static' then self:updateHitbox(); self.inited = true end
        end
    end
    self.rendermode = 1
    self.verticles = over:copy()
    if ouvt == nil then self.uvtData = H.arr({[0] = 0, 0, 1, 0, 0, 1, 1, 1}, 8) else self.uvtData = ouvt:copy() end
    local last = NoteObject.lastShape
    if last and last.verts == over then self.flat = last.flat else self.flat = nil end
    self.x = 0; self.y = 0; self.offset:set()
end
function Obj:pathrender()
    if self.kind == 'strum' and not self.inited then
        self.scale:set(1, 1)
        if self.animation.curAnim.name == 'static' then self:updateHitbox(); self.inited = true end
    end
    self.offset:set(); self.rendermode = 2; self.x = 0; self.y = 0
end
function Obj:scaleW()
    self.scale:set(1, 1)
    self:updateHitbox()
    local lt = NoteObject.toScreen(self.wx - self.width / 2, self.wy - self.height / 2, self.z)
    local rb = NoteObject.toScreen(self.wx + self.width / 2, self.wy + self.height / 2, self.z)
    self:setGraphicSize(Std.int(rb[0] - lt[0]), Std.int(rb[1] - lt[1]))
    if Std.int(rb[0] - lt[0]) < 1 or Std.int(rb[1] - lt[1]) < 1 or self.z < 0 then self.scale:set(0, 0) end
    self:updateHitbox()
    self.x = lt[0]; self.y = lt[1]
end

NoteObject.new = function(x, y)
    local o = Obj.new('obj')
    S.nObj = S.nObj + 1
    o.tag = 'gxObj' .. S.nObj
    o.dead = false
    pcall(makeLuaSprite, o.tag, nil, 0, 0)
    pcall(addLuaSprite, o.tag, true)
    pcall(setObjectCamera, o.tag, 'hud')
    o.screen = true
    S.objs[#S.objs + 1] = o
    return o
end

Note.new = function(strumTime, noteData, prevNote, sync, sustainNote, endNote)
    local o = Obj.new('note')
    o.virtual = true
    o.strumTime = strumTime; o.noteData = noteData; o.isSustainNote = sustainNote or false; o.isEnd = endNote or false
    o.animation = Anim.new(o)
    o.prevNote = prevNote or o
    return o
end

do
    local tri, mtri = NoteObject.triangles, NoteObject.multiTriangles
    NoteObject.triangles = function(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
        local r = tri(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
        local f = tri(x, y, z, width, height, 0, 0, 0, midx, midy, midz, screen)
        NoteObject.lastShape = {verts = r[0], flat = f[0]}
        return r
    end
    NoteObject.multiTriangles = function(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
        local r = mtri(x, y, z, width, height, ax, ay, az, midx, midy, midz, screen)
        local z1, z2, z3 = H.arr({[0] = 0}, ax.n), H.arr({[0] = 0}, ax.n), H.arr({[0] = 0}, ax.n)
        for i = 0, ax.n - 1 do z1[i] = 0; z2[i] = 0; z3[i] = 0 end
        local f = mtri(x, y, z, width, height, z1, z2, z3, midx, midy, midz, screen)
        NoteObject.lastShape = {verts = r[0], flat = f[0]}
        return r
    end
end

FlxG.camera = setmetatable({}, {
    __index = function(self, k) if k == 'zoom' then return getProperty('camGame.zoom') or 1 end end,
    __newindex = function(self, k, v) if k == 'zoom' then setProperty('camGame.zoom', v) end end,
})
local State = {}
State.__index = function(t, k)
    if k == 'camZooming' then return getProperty('camZooming') == true end
    return State[k]
end
local camHUDproxy = setmetatable({}, {
    __index = function(self, k) if k == 'zoom' then return getProperty('camHUD.zoom') or 1 end end,
    __newindex = function(self, k, v) if k == 'zoom' then setProperty('camHUD.zoom', v) end end,
})
local state = setmetatable({camHUD = camHUDproxy}, State)
state.dad = {playAnim = function(self, a, f) pcall(playAnim, 'dad', a, f) end}
local endPart, minHealth = 172800, 0.01
local function inEndPart() return getSongPosition() + CFG.timeOffset >= endPart end
function State:changeHealth(v)
    local h = getHealth and getHealth() or nil
    if h then
        h = h + v
        if h < minHealth and inEndPart() then h = minHealth end
        setHealth(h)
    end
end
function State:addObject(o) end
function State:destroyObject(o)
    if o ~= nil and o.tag and not o.dead then o.dead = true; pcall(setProperty, o.tag .. '.alpha', 0) end
end
PlayState.playstate = state

function State:generateStaticArrow(player, strumID, skinType, spec)
    if spec == nil then spec = 0 end
    local bs = S.strums[player * 4 + strumID]
    local o = Obj.new('strum')
    o.animation = Anim.new(o); o.animation.curAnim.name = 'static'
    o.player = player; o.ID = strumID; o.spec = spec; o.extra = true
    o.frameWidth, o.frameHeight = bs.fw0, bs.fh0
    o.ow, o.oh = bs.ow, bs.oh
    o.scale:set(bs.sx0, bs.sy0)
    o.x = 50 + 640 * player + Note.swagWidth * strumID
    o.y = S.strumY
    o.width, o.height = bs.ow, bs.oh
    o.alpha = 1
    S.nExtra = S.nExtra + 1
    o.xid = S.nExtra
    S.extras[#S.extras + 1] = o
    S.strums[100 + o.xid] = o
    if S.hxOK then
        local ok = runHaxeFunction('gxAddStrum', {o.xid + 0.0, player + 0.0, strumID + 0.0})
        if ok ~= true then S.hxFails = S.hxFails + 1; o.virtual = true end
    else
        o.virtual = true
    end
    return o
end

local HX = [==[
var gxCam = null;
var gxShader = null;
var gxFilter = null;
var gxOn = false;
var gxFailed = '';
var gxExtra = [];
var gxPrev = [];

function gxRollback() {
    try {
        var hud = [game.camHUD];
        for (o in gxPrev) o.cameras = hud;
    } catch (e:Dynamic) {
    }
    gxPrev = [];
    try {
        for (sp in game.grpNoteSplashes.members) {
            if (sp != null) {
                sp.cameras = null;
                sp.copyX = true;
                sp.copyY = true;
                sp.babyArrow = game.playerStrums.members[sp.noteData % 4];
                if (sp.config != null) sp.scale.set(sp.config.scale, sp.config.scale);
                sp.angle = 0;
            }
        }
    } catch (e:Dynamic) {
    }
    try {
        if (gxCam != null && FlxG.cameras.list.indexOf(gxCam) >= 0) FlxG.cameras.remove(gxCam, true);
        if (FlxG.cameras.list.indexOf(game.camOther) < 0) FlxG.cameras.add(game.camOther, false);
    } catch (e:Dynamic) {
    }
    gxOn = false;
    gxCam = null;
    gxFilter = null;
    gxShader = null;
}

function gxSetup(w, h, ml, mt, mr, mb) {
    try {
        gxShader = game.createRuntimeShader('galaxy3d');
        if (gxShader == null) return false;
        if (!game.runtimeShaders.exists('galaxy3d')) return false;
        gxShader.setFloatArray('uSize', [w + ml + mr, h + mt + mb]);
        gxShader.setFloatArray('uGame', [w, h]);
        gxShader.setFloatArray('uMargin', [ml, mt]);
        gxShader.setFloat('uZoom', 1.0);
        gxShader.setFloatArray('uHr0', [1.0, 0.0, 0.0]);
        gxShader.setFloatArray('uHr1', [0.0, 1.0, 0.0]);
        gxShader.setFloatArray('uHr2', [0.0, 0.0, 1.0]);
        if (gxShader.getFloatArray('uSize') == null || gxShader.getFloatArray('uGame') == null
            || gxShader.getFloatArray('uMargin') == null || gxShader.getFloat('uZoom') == null
            || gxShader.getFloatArray('uHr0') == null || gxShader.getFloatArray('uHr1') == null
            || gxShader.getFloatArray('uHr2') == null) {
            gxRollback();
            return false;
        }
        try {
            gxShader.onError = function(err) {
                gxFailed = 'error';
            };
        } catch (e:Dynamic) {
        }
        gxFilter = new ShaderFilter(gxShader);
        gxCam = new FlxCamera(-Std.int(ml), -Std.int(mt), Std.int(w + ml + mr), Std.int(h + mt + mb));
        gxCam.scroll.set(-ml, -mt);
        gxCam.bgColor = 0;
        gxCam.filters = [gxFilter];
        gxCam.visible = false;
        FlxG.cameras.remove(game.camOther, false);
        FlxG.cameras.add(gxCam, false);
        FlxG.cameras.add(game.camOther, false);
        gxOn = false;
        return true;
    } catch (e:Dynamic) {
        gxRollback();
        return false;
    }
}

function gxFrame(active, a0, a1, a2, b0, b1, b2, c0, c1, c2) {
    if (gxFailed != '') return false;
    var on = (active > 0.5);
    gxOn = on;
    if (on) {
        var hud = game.camHUD;
        gxCam.visible = hud.visible;
        gxCam.alpha = hud.alpha;
        gxShader.setFloat('uZoom', hud.zoom);
        gxShader.setFloatArray('uHr0', [a0, a1, a2]);
        gxShader.setFloatArray('uHr1', [b0, b1, b2]);
        gxShader.setFloatArray('uHr2', [c0, c1, c2]);
    } else {
        gxCam.visible = false;
    }
    return true;
}

function gxAssign(str) {
    try {
        var a = str.split(',');
        var hud = [game.camHUD];
        var cam = [gxCam];
        for (o in gxPrev) o.cameras = hud;
        gxPrev = [];
        var nN = Std.parseInt(a[0]);
        var nS = Std.parseInt(a[1]);
        var nE = Std.parseInt(a[2]);
        var done = 0;

        for (k in 0...nN) {
            var n = game.notes.members[Std.parseInt(a[3 + k])];
            if (n != null) {
                n.cameras = cam;
                gxPrev.push(n);
                if (n.cameras != null && n.cameras[0] == gxCam) done += 1;
            }
        }
        for (k in 0...nS) {
            var s = game.strumLineNotes.members[Std.parseInt(a[3 + nN + k])];
            if (s != null) {
                s.cameras = cam;
                gxPrev.push(s);
                if (s.cameras != null && s.cameras[0] == gxCam) done += 1;
            }
        }
        for (k in 0...nE) {
            var e = gxExtra[Std.parseInt(a[3 + nN + nS + k])];
            if (e != null) {
                e.cameras = cam;
                gxPrev.push(e);
                if (e.cameras != null && e.cameras[0] == gxCam) done += 1;
            }
        }
        return done;
    } catch (e:Dynamic) {
        return false;
    }
}

function gxWarm(show) {
    if (gxCam != null && !gxOn) gxCam.visible = show;
    return true;
}

function gxError() {
    return gxFailed;
}

function gxCheck() {
    if (gxFailed != '') return false;
    try {
        return gxShader.glProgram != null;
    } catch (e:Dynamic) {
        return true;
    }
}

function gxRelease() {
    gxRollback();
    return true;
}

function gxSplashSync() {
    var w = Note.swagWidth;
    for (sp in game.grpNoteSplashes.members) {
        if (sp == null || !sp.alive || !sp.copyX) continue;
        var s = sp.babyArrow;
        if (s == null) continue;
        if (s.scale == null) {
            sp.copyX = false;
            sp.copyY = false;
            continue;
        }
        sp.x = s.x - w * 0.95;
        sp.y = s.y - w;
        gxSplashFit(sp, s, s.width, s.height);
        if (sp._cameras != s._cameras) sp.cameras = s._cameras;
    }
    return true;
}

function gxSplashFit(sp, o, bw, bh) {
    var w = Note.swagWidth;
    var c = (sp.config != null) ? sp.config.scale : 1;
    var kx = o.scale.x / 0.7;
    var ky = o.scale.y / 0.7;
    if (Math.abs(kx - 1) < 0.02) kx = 1;
    if (Math.abs(ky - 1) < 0.02) ky = 1;
    sp.scale.set(c * kx, c * ky);
    sp.origin.set(bw * 0.5 + w * 0.95 + sp.offset.x, bh * 0.5 + w + sp.offset.y);
    sp.angle = o.angle;
}

function gxCamOf(o) {
    var c = o._cameras;
    if (c == null || c.length == 0 || c[0] == game.camHUD) return null;
    return c[0];
}

function gxSplashFix(idx) {
    var n = game.notes.members[Std.int(idx)];
    if (n == null) return false;
    var lane = n.noteData;
    var rs = game.playerStrums.members[lane];
    if (rs == null) return false;
    var sp = null;
    for (o in game.grpNoteSplashes.members) {
        if (o != null && o.alive && o.babyArrow == rs && o.aliveTime == 0) {
            sp = o;
            break;
        }
    }
    if (sp == null) return false;
    var nx = n.x + n.width * 0.5;
    var ny = n.y + n.height * 0.5;
    var nc = gxCamOf(n);
    var list = [rs];
    for (e in gxExtra) if (e != null) list.push(e);
    var best = null;
    var bestD = 0.0;
    var bestSame = false;
    for (s in list) {
        if (s == null || s.scale == null || s.player != 1 || s.noteData != lane || !s.visible || s.alpha < 0.05 || s.x < -5000) continue;
        var dx = s.x + s.width * 0.5 - nx;
        var dy = s.y + s.height * 0.5 - ny;
        var d = dx * dx + dy * dy;
        var same = gxCamOf(s) == nc;
        if (best == null || (same && !bestSame) || (same == bestSame && d < bestD)) {
            best = s;
            bestD = d;
            bestSame = same;
        }
    }
    if (best != null) {
        sp.babyArrow = best;
        sp.copyX = true;
        sp.copyY = true;
        gxSplashSync();
        return true;
    }
    var w = Note.swagWidth;
    sp.copyX = false;
    sp.copyY = false;
    sp.x = nx - rs.width * 0.5 - w * 0.95;
    sp.y = ny - rs.height * 0.5 - w;
    gxSplashFit(sp, n, rs.width, rs.height);
    sp.cameras = n._cameras;
    return true;
}

function gxAddStrum(id, player, lane) {
    try {
        var s = Type.createInstance(Type.resolveClass('objects.StrumNote'), [0, 0, Std.int(lane), Std.int(player)]);
        s.playAnim('static', true);
        s.sustainReduce = false;
        s.scrollFactor.set(1, 1);
        s.alpha = 0;
        var at = game.noteGroup.members.indexOf(game.notes);
        if (at < 0) game.noteGroup.add(s); else game.noteGroup.insert(at, s);
        gxExtra[Std.int(id)] = s;
        return true;
    } catch (e:Dynamic) {
        return false;
    }
}

var gxAnims = [];
var gxAnimNames = ['static', 'pressed', 'confirm'];

function gxSetStrums(str) {
    var v = str.split(',');
    var i = 0;
    while (i + 7 < v.length) {
        var id = Std.parseInt(v[i]);
        var s = gxExtra[id];
        if (s != null) {
            s.x = Std.parseFloat(v[i + 1]);
            s.y = Std.parseFloat(v[i + 2]);
            s.scale.x = Std.parseFloat(v[i + 3]);
            s.scale.y = Std.parseFloat(v[i + 4]);
            s.angle = Std.parseFloat(v[i + 5]);
            s.alpha = Std.parseFloat(v[i + 6]);
            var c = Std.parseInt(v[i + 7]);
            if (gxAnims[id] != c) {
                gxAnims[id] = c;
                s.playAnim(gxAnimNames[c], true);
            }
        }
        i += 8;
    }
    return true;
}

function gxDelStrum(id) {
    var s = gxExtra[Std.int(id)];
    if (s != null) {
        game.noteGroup.remove(s, true);
        s.destroy();
        gxExtra[Std.int(id)] = null;
    }
    return true;
}

function gxNoteState() {
    var out = [];
    for (o in game.notes.members) {
        if (o == null) {
            out.push(-1);
            out.push(0);
            continue;
        }
        var f = 0;
        if (o.wasGoodHit) f += 1;
        if (o.tooLate) f += 2;
        if (o.prevNote != null && o.prevNote.wasGoodHit) f += 8;
        out.push(o.ID);
        out.push(f);
    }
    return out;
}

function gxStrumAnims() {
    var out = [];
    for (s in game.strumLineNotes.members) out.push((s == null || s.animation.curAnim == null) ? '' : s.animation.curAnim.name);
    return out;
}

function gxNoteInfo(idx) {
    var out = [];
    var m = game.notes.members;
    for (k in idx) {
        var o = m[Std.int(k)];
        if (o == null) {
            for (f in 0...16) out.push(null);
            continue;
        }
        var p = o.parent;
        var a = o.animation.curAnim;
        out.push(o.strumTime);
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(o.isSustainNote ? 1 : 0);
        out.push(a == null ? '' : a.name);
        out.push(o.frameWidth);
        out.push(o.frameHeight);
        out.push(o.width);
        out.push(o.height);
        out.push(o.scale.x);
        out.push(o.scale.y);
        out.push(o.multAlpha);
        out.push(o.offsetX);
        out.push(o.sustainLength);
        out.push(p == null ? null : p.strumTime);
        out.push(p == null ? null : p.sustainLength);
    }
    return out;
}

function gxNotePut(a) {
    var gs = [game.notes.members, game.strumLineNotes.members];
    var k = 0;
    while (k < a.length) {
        var o = gs[Std.int(a[k])][Std.int(a[k + 1])];
        if (o != null) {
            var c = a[k + 2];
            var v = a[k + 3];
            if (c == 0) o.x = v;
            else if (c == 1) o.y = v;
            else if (c == 2) o.angle = v;
            else if (c == 3) o.alpha = v;
            else if (c == 4) o.scale.x = v;
            else if (c == 5) o.scale.y = v;
            else if (c == 11) o.ID = Std.int(v);
            else if (c == 12) o.copyX = v;
            else if (c == 13) o.copyY = v;
            else if (c == 14) o.copyAngle = v;
            else if (c == 15) o.copyAlpha = v;
            else if (c == 16) o.flipY = v;
            else if (c == 17) o.scrollFactor.x = v;
            else if (c == 18) o.scrollFactor.y = v;
        }
        k += 4;
    }
    return true;
}
]==]

local HXOK = false
local NS = nil
local PUT, putN = {}, 0
local PUTF = {[0] = 'x', [1] = 'y', [2] = 'angle', [3] = 'alpha', [4] = 'scale.x', [5] = 'scale.y', [11] = 'ID',
    [12] = 'copyX', [13] = 'copyY', [14] = 'copyAngle', [15] = 'copyAlpha', [16] = 'flipY', [17] = 'scrollFactor.x',
    [18] = 'scrollFactor.y'}
local PUTG = {[0] = 'notes', 'strumLineNotes'}
local FLAG = {wasGoodHit = 1, tooLate = 2, ['prevNote.wasGoodHit'] = 8}

local function readState()
    NS = HXOK and runHaxeFunction('gxNoteState', {}) or nil
    if type(NS) ~= 'table' then NS = nil end
end

local function noteCount()
    if NS then return #NS / 2 end
    return getProperty('notes.length') or 0
end

local function noteId(i)
    if NS then return NS[2 * i + 1] end
    return getPropertyFromGroup('notes', i, 'ID')
end

local function noteFlag(i, name)
    if NS then
        local b = FLAG[name]
        return NS[2 * i + 2] % (2 * b) >= b
    end
    return getPropertyFromGroup('notes', i, name) == true
end

local function qset(g, i, c, v)
    if HXOK then
        PUT[putN + 1], PUT[putN + 2], PUT[putN + 3], PUT[putN + 4] = g, i, c, v
        putN = putN + 4
    else
        setPropertyFromGroup(PUTG[g], i, PUTF[c], v)
    end
end

local function qflush()
    if putN == 0 then return end
    runHaxeFunction('gxNotePut', {PUT})
    PUT, putN = {}, 0
end

local INFO = {strumTime = 1, noteData = 2, mustPress = 3, isSustainNote = 4, ['animation.curAnim.name'] = 5,
    frameWidth = 6, frameHeight = 7, width = 8, height = 9, ['scale.x'] = 10, ['scale.y'] = 11, multAlpha = 12,
    offsetX = 13, sustainLength = 14, ['parent.strumTime'] = 15, ['parent.sustainLength'] = 16}
local INFOBOOL = {mustPress = true, isSustainNote = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 16} end
end

local function noteReader(i)
    local c = infoCache[i]
    if c == nil then
        prefetchInfo({i})
        c = infoCache[i]
    end
    infoCache[i] = nil
    if c == nil then
        return function(name) return getPropertyFromGroup('notes', i, name) end
    end
    local t, base = c[1], c[2]
    return function(name)
        local v = t[base + INFO[name]]
        if INFOBOOL[name] then return v == 1 end
        if v == '' and name == 'animation.curAnim.name' then return nil end
        return v
    end
end

local SA = nil

local function readStrumAnims()
    SA = HXOK and runHaxeFunction('gxStrumAnims', {}) or nil
    if type(SA) ~= 'table' then SA = nil end
end

local function strumAnim(i)
    if SA then
        local nm = SA[i + 1]
        if nm == '' then return nil end
        return nm
    end
    return getPropertyFromGroup('strumLineNotes', i, 'animation.curAnim.name')
end

local PROPCODE = {x = 0, y = 1, angle = 2, alpha = 3, ['scale.x'] = 4, ['scale.y'] = 5}

local function hxError()
    local r = runHaxeFunction('gxError')
    return type(r) == 'string' and r ~= ''
end

local function fallbackToLua()
    if S.mode == 'lua' then return end
    S.mode = 'lua'; S.filterOn = false
    pcall(runHaxeFunction, 'gxRelease')
end

local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end
local RAD = 180 / math.pi

local function solveH(s, d)
    local A = {}
    for k = 0, 3 do
        local x, y = s[2 * k], s[2 * k + 1]
        local u, v = d[2 * k], d[2 * k + 1]
        A[2 * k + 1] = {x, y, 1, 0, 0, 0, -u * x, -u * y, u}
        A[2 * k + 2] = {0, 0, 0, x, y, 1, -v * x, -v * y, v}
    end
    for c = 1, 8 do
        local p, best = c, math.abs(A[c][c])
        for r = c + 1, 8 do if math.abs(A[r][c]) > best then p, best = r, math.abs(A[r][c]) end end
        if best < 1e-12 then return nil end
        A[c], A[p] = A[p], A[c]
        for r = 1, 8 do
            if r ~= c then
                local f = A[r][c] / A[c][c]
                if f ~= 0 then for k = c, 9 do A[r][k] = A[r][k] - f * A[c][k] end end
            end
        end
    end
    local h = {}
    for i = 1, 8 do h[i] = A[i][9] / A[i][i] end
    return {h[1], h[2], h[3], h[4], h[5], h[6], h[7], h[8], 1}
end
local function inv3(m)
    local a, b, c, d, e, f, g, h, i = m[1], m[2], m[3], m[4], m[5], m[6], m[7], m[8], m[9]
    local A, Bc, C = e * i - f * h, -(d * i - f * g), d * h - e * g
    local det = a * A + b * Bc + c * C
    if math.abs(det) < 1e-18 then return nil end
    return {A / det, (c * h - b * i) / det, (b * f - c * e) / det,
            Bc / det, (a * i - c * g) / det, (c * d - a * f) / det,
            C / det, (b * g - a * h) / det, (a * e - b * d) / det}
end
local function applyM(m, x, y)
    local w = m[7] * x + m[8] * y + m[9]
    if w <= 1e-9 then return nil end
    return (m[1] * x + m[2] * y + m[3]) / w, (m[4] * x + m[5] * y + m[6]) / w
end

local function quadOf(o)
    if o.rendermode == 1 then
        if o.verticles == nil then return nil end
        return o.verticles
    elseif o.rendermode == 2 then
        local r = o.renderer
        if r == nil then return nil end
        local rem = 1 - r.bili
        if rem < 0 then rem = 0 end
        local n = math.floor((1 - rem) / 0.1 + 1e-6)
        if n < 1 then return nil end
        local l = r:start(rem, rem + 0.1 * n)
        if l == nil then return nil end
        local v = l[0]

        local lim = 1500
        local far = false
        for j = 0, 6, 2 do
            local x, y = v[j], v[j + 1]
            if x ~= x or y ~= y or x < -lim or x > 1280 + lim or y < -lim or y > 720 + lim then far = true end
        end
        if far then
            local f0, f1, f2, f3, e0, e1, e2, e3
            local a, guard = rem, 0
            while a + 0.1 < 1 and guard < 12 do
                guard = guard + 1
                local b = a + 0.1
                local sl = r:start(a, b)
                if sl == nil then break end
                local sv = sl[0]
                local x0, x1, y0, y1 = 1e18, -1e18, 1e18, -1e18
                for j = 0, 6, 2 do
                    local x, y = sv[j], sv[j + 1]
                    if x < x0 then x0 = x end
                    if x > x1 then x1 = x end
                    if y < y0 then y0 = y end
                    if y > y1 then y1 = y end
                end
                if x1 > -100 and x0 < 1380 and y1 > -100 and y0 < 820 and (x1 - x0 > 0 or y1 - y0 > 0) then
                    if f0 == nil then f0, f1, f2, f3 = sv[0], sv[1], sv[2], sv[3] end
                    e0, e1, e2, e3 = sv[4], sv[5], sv[6], sv[7]
                end
                a = b
            end
            if f0 == nil then return nil end
            return {[0] = f0, f1, f2, f3, e0, e1, e2, e3}
        end
        return v
    end
    local sw, sh = o.frameWidth * o.scale.x, o.frameHeight * o.scale.y
    local cx, cy = o.x + o.width / 2, o.y + o.height / 2
    local a = o.angle * math.pi / 180
    local ca, sa = math.cos(a), math.sin(a)
    local hx, hy = sw / 2, sh / 2
    local function P(dx, dy) return cx + dx * ca - dy * sa, cy + dx * sa + dy * ca end
    local x0, y0 = P(-hx, -hy); local x1, y1 = P(hx, -hy); local x2, y2 = P(-hx, hy); local x3, y3 = P(hx, hy)
    return {[0] = x0, y0, x1, y1, x2, y2, x3, y3}
end

local function fitQuad(q, fw, fh)
    local ux, uy = (q[2] + q[6]) * 0.5 - (q[0] + q[4]) * 0.5, (q[3] + q[7]) * 0.5 - (q[1] + q[5]) * 0.5
    local vx, vy = (q[4] + q[6]) * 0.5 - (q[0] + q[2]) * 0.5, (q[5] + q[7]) * 0.5 - (q[1] + q[3]) * 0.5
    local lu, lv = math.sqrt(ux * ux + uy * uy), math.sqrt(vx * vx + vy * vy)
    if lu < 0.01 or lv < 0.01 then return nil end
    local cx, cy = (q[0] + q[2] + q[4] + q[6]) * 0.25, (q[1] + q[3] + q[5] + q[7]) * 0.25
    local thU = atan2(uy, ux) * RAD
    local thV = atan2(-vx, vy) * RAD
    local d = thU - thV
    while d > 180 do d = d - 360 end
    while d < -180 do d = d + 360 end

    local ratio = (lu >= lv) and (lu / lv) or (lv / lu)
    local w = (ratio - 1.15) / 0.45
    if w < 0 then w = 0 elseif w > 1 then w = 1 end
    local wU = (lu >= lv) and (0.5 + 0.5 * w) or (0.5 - 0.5 * w)
    local th = thV + d * wU

    local cross = math.abs(ux * vy - uy * vx)
    local du, dv = lu, lv
    if w > 0 then
        local pu, pv
        if lu >= lv then pu = lu; pv = cross / lu else pv = lv; pu = cross / lv end
        du = lu + (pu - lu) * w
        dv = lv + (pv - lv) * w
    end
    if du < 0.2 or dv < 0.2 then return nil end
    local sx = du / fw
    if ux * vy - uy * vx < 0 then sx = -sx end
    return cx, cy, sx, dv / fh, th
end

local function put(o, prop, v)
    local c = o.c
    if c[prop] == v then return end
    c[prop] = v
    if o.tag then setProperty(o.tag .. '.' .. prop, v)
    elseif o.g then qset(o.g == 'notes' and 0 or 1, o.i, PROPCODE[prop], v) end
end

local function hideObj(o)
    if o.xid then o.xr = {0, 0, 1, 1, 0, 0, o.animCode or 0} else put(o, 'alpha', 0) end
end

local function rectCorners(cx, cy, fw, fh, sx, sy, th)
    local a = th * math.pi / 180
    local ca, sa = math.cos(a), math.sin(a)
    local hx, hy = fw * sx * 0.5, fh * sy * 0.5
    return {[0] = cx - hx * ca + hy * sa, cy - hx * sa - hy * ca,
            cx + hx * ca + hy * sa, cy + hx * sa - hy * ca,
            cx - hx * ca - hy * sa, cy - hx * sa + hy * ca,
            cx + hx * ca - hy * sa, cy + hx * sa + hy * ca}
end
local function cornerErr(a, b)
    local e = 0
    for k = 0, 3 do
        local dx, dy = a[2 * k] - b[2 * k], a[2 * k + 1] - b[2 * k + 1]
        local d = dx * dx + dy * dy
        if d > e then e = d end
    end
    return math.sqrt(e)
end
local function validFit(cx, cy, sx, sy, th)
    return cx ~= nil and cx == cx and cy == cy and sx == sx and sy == sy and th == th
        and math.abs(cx) < 30000 and math.abs(cy) < 30000 and math.abs(sx) < 400 and math.abs(sy) < 400
end

local function flushObj(o, Hi, Hm)
    if o.dead or o.virtual then return false end
    local hide = (not o.visible) or (o.alpha <= 0)
    if (not o.mustPress) and S.hideOpp and (o.kind ~= 'obj') and (o.kind == 'note' or o.player == 0) then hide = true end
    if hide then hideObj(o); return false end
    local q = quadOf(o)
    if q == nil then hideObj(o); return false end
    local fw, fh = o.frameWidth, o.frameHeight
    local q0 = q
    local cx, cy, sx, sy, th = fitQuad(q, fw, fh)
    local eS = 1e9
    if validFit(cx, cy, sx, sy, th) then eS = cornerErr(rectCorners(cx, cy, fw, fh, sx, sy, th), q0) end
    local flat, eF = false
    if Hi and not o.screen then
        local f, ok = {}, true
        for k = 0, 3 do
            local fx, fy = applyM(Hi, q0[2 * k], q0[2 * k + 1])
            if fx == nil or math.abs(fx) > 20000 or math.abs(fy) > 20000 then ok = false; break end
            f[2 * k], f[2 * k + 1] = fx, fy
        end
        if ok then
            local c2, d2, sx2, sy2, th2 = fitQuad(f, fw, fh)
            if validFit(c2, d2, sx2, sy2, th2) then
                local rc = rectCorners(c2, d2, fw, fh, sx2, sy2, th2)
                local mapped, good = {}, true
                for k = 0, 3 do
                    local X, Y = applyM(Hm, rc[2 * k], rc[2 * k + 1])
                    if X == nil then good = false; break end
                    mapped[2 * k], mapped[2 * k + 1] = X, Y
                end
                if good then
                    eF = cornerErr(mapped, q0)
                    if eF + 0.75 < eS then
                        local ax0, ax1, ay0, ay1 = 1e9, -1e9, 1e9, -1e9
                        for k = 0, 3 do
                            local rx, ry = rc[2 * k], rc[2 * k + 1]
                            if rx < ax0 then ax0 = rx end
                            if rx > ax1 then ax1 = rx end
                            if ry < ay0 then ay0 = ry end
                            if ry > ay1 then ay1 = ry end
                        end
                        local inside = true
                        if ax0 < S.cvx0 or ax1 > S.cvx1 or ay0 < S.cvy0 or ay1 > S.cvy1 then
                            inside = false
                            local bx0, bx1 = math.max(ax0, S.cvx0), math.min(ax1, S.cvx1)
                            local by0, by1 = math.max(ay0, S.cvy0), math.min(ay1, S.cvy1)
                            if bx1 > bx0 and by1 > by0 then
                                local X1, Y1 = applyM(Hm, bx0, by0)
                                local X2, Y2 = applyM(Hm, bx1, by0)
                                local X3, Y3 = applyM(Hm, bx1, by1)
                                local X4, Y4 = applyM(Hm, bx0, by1)
                                if X1 and X2 and X3 and X4 then
                                    local kept = math.abs((X1 * Y2 - X2 * Y1) + (X2 * Y3 - X3 * Y2) + (X3 * Y4 - X4 * Y3) + (X4 * Y1 - X1 * Y4)) * 0.5
                                    local whole = math.abs((q0[0] * q0[3] - q0[2] * q0[1]) + (q0[2] * q0[7] - q0[6] * q0[3]) + (q0[6] * q0[5] - q0[4] * q0[7]) + (q0[4] * q0[1] - q0[0] * q0[5])) * 0.5
                                    if whole > 1 and kept >= 0.9 * whole then inside = true end
                                end
                            end
                        end
                        if inside then cx, cy, sx, sy, th = c2, d2, sx2, sy2, th2; flat = true end
                    end
                end
            end
        end
    end
    if not validFit(cx, cy, sx, sy, th) then hideObj(o); return false end
    local px, py = cx - o.ow / 2, cy - o.oh / 2
    if o.xid then
        o.xr = {px, py, sx, sy, th, o.alpha, o.animCode or 0}
        return flat
    end
    put(o, 'x', px); put(o, 'y', py)
    put(o, 'scale.x', sx); put(o, 'scale.y', sy)
    put(o, 'angle', th)
    put(o, 'alpha', o.alpha)
    return flat
end

local function drawPhase(o)
    local rm = o.rendermode
    if rm == 2 then
        if o.renderer ~= nil and o.alpha > 0 and o.visible and o.active then
            o.scale:set(1, 1); o:updateHitbox()
        end
    elseif rm == 1 then
        if o.verticles ~= nil and o.alpha > 0 and o.visible and o.active then
            if o.kind ~= 'strum' then o.scale:set(1, 1); o:updateHitbox() end
        end
    else
        if o.kind == 'strum' then o.inited = false end
    end
end

local function shapeAfterPos(o)
    if not o.isSustainNote then return end
    if FlxG.save.data.downscroll then o.angle = 180 else o.angle = 0 end
    if o.rendermode ~= 0 then return end
    local down = FlxG.save.data.downscroll
    local nm = o.animation.curAnim.name
    if down and nm:endsWith('end') then o.y = o.y + o.height end
    local eaten = (not o.mustPress) or o.wasGoodHit or (o.prevNote.wasGoodHit and not o.canBeHit)
    if not eaten then return end
    local cut = S.strumY + Note.swagWidth / 2
    if down then
        if o.y + o.height >= cut then
            o.height = math.max(0, cut - o.y); o.scale.y = o.height / o.frameHeight
        end
    else
        if o.y <= cut then
            local d = cut - o.y
            o.y = cut; o.height = math.max(0, o.height - d); o.scale.y = o.height / o.frameHeight
        end
    end
end

local function specOf(t, lane, must)
    local tb = SPEC[(must and 4 or 0) + lane]
    if tb == nil then return 0 end
    local k = math.floor(t + 0.5)
    for d = 0, 3 do
        local v = tb[k + d] or tb[k - d]
        if v then return v end
    end
    return 0
end

local function laneBaseX(must, lane) return 50 + 112 * lane + (must and 640 or 0) end

local function registerNote(i)
    S.nextId = S.nextId + 1
    local g = 'notes'
    local get = noteReader(i)
    local o = Obj.new('note')
    o.g, o.i = g, i
    o.animation = Anim.new(o)
    o.mustPress = (get('mustPress') == true)
    o.noteData = get('noteData') or 0
    o.isSustainNote = (get('isSustainNote') == true)
    local nm = get('animation.curAnim.name')
    o.animation.curAnim.name = (type(nm) == 'string') and nm or 'scroll'
    local pt = get('strumTime') or 0
    o.psychT = pt
    local step = S.stepMs
    if o.isSustainNote then
        local par = get('parent.strumTime') or pt
        o.strumTime = pt + step
        o.sustainOrder = math.floor((pt - par) / step + 0.5)
        o.sustainLength = (get('parent.sustainLength') or 0) / step
        o.spec = specOf(par, o.noteData, o.mustPress)
        o.isLastSustain = o.animation.curAnim.name:endsWith('holdend')
    else
        o.strumTime = pt
        o.sustainLength = get('sustainLength') or 0
        o.spec = specOf(pt, o.noteData, o.mustPress)
    end
    o.frameWidth = get('frameWidth') or 157
    o.frameHeight = get('frameHeight') or 154
    o.width = get('width') or 110
    o.height = get('height') or 108
    o.ow, o.oh = o.width, o.height
    o.scale:set(get('scale.x') or 0.7, get('scale.y') or 0.7)
    o.psx, o.psy = o.scale.x, o.scale.y
    local ma = get('multAlpha')
    if type(ma) ~= 'number' then ma = o.isSustainNote and 0.6 or 1 end
    o.alpha = ma
    local offX = get('offsetX') or 0
    o.x = laneBaseX(o.mustPress, o.noteData) + offX
    o.y = -2000
    if not o.isSustainNote then Note.noteWidth[o.noteData] = o.width; Note.noteHeight[o.noteData] = o.height end
    qset(0, i, 11, S.nextId)
    qset(0, i, 12, false); qset(0, i, 13, false)
    qset(0, i, 14, false); qset(0, i, 15, false)
    if o.isSustainNote then qset(0, i, 16, false) end
    if S.mode == 'shader' then
        qset(0, i, 17, 1); qset(0, i, 18, 1)
    end
    S.notes[S.nextId] = o
    o.sid = S.nextId
    if songKey == 'peace' then M.clone(o) end
    if o.spec ~= 0 then S.nSpec = (S.nSpec or 0) + 1 end
    return o
end

local function targetAlpha(side)
    if side == 1 then return 1 end
    if getPropertyFromClass('backend.ClientPrefs', 'data.opponentStrums') == false then return 0 end
    return 1
end

local function initStrums()
    local n = getProperty('strumLineNotes.length')
    if n == nil or n < 8 then return false end
    S.W, S.H = screenWidth or 1280, screenHeight or 720
    S.stepMs = 60000 / (CFG.bpm or bpm or 100) / 4
    Conductor.stepCrochet = S.stepMs
    S.strumY = downscroll and 550 or 50
    S.hideOpp = (getPropertyFromClass('backend.ClientPrefs', 'data.opponentStrums') == false)
    for i = 0, 7 do
        local g = 'strumLineNotes'
        local side, lane = (i < 4) and 0 or 1, i % 4
        local o = Obj.new('strum')
        o.g, o.i = g, i
        o.animation = Anim.new(o)
        o.player = side; o.ID = lane; o.spec = 0
        o.frameWidth = getPropertyFromGroup(g, i, 'frameWidth') or 157
        o.frameHeight = getPropertyFromGroup(g, i, 'frameHeight') or 154
        o.width = getPropertyFromGroup(g, i, 'width') or 110
        o.height = getPropertyFromGroup(g, i, 'height') or 108
        o.ow, o.oh = o.width, o.height
        o.fw0, o.fh0 = o.frameWidth, o.frameHeight
        local sx0, sy0 = getPropertyFromGroup(g, i, 'scale.x') or 0.7, getPropertyFromGroup(g, i, 'scale.y') or 0.7
        o.sx0, o.sy0 = sx0, sy0
        o.scale:set(sx0, sy0)
        o.px0 = getPropertyFromGroup(g, i, 'x'); o.py0 = getPropertyFromGroup(g, i, 'y'); o.pa0 = targetAlpha(side)
        if CFG.originalLayout then
            o.x = laneBaseX(side == 1, lane); o.y = S.strumY
        else
            o.x = getPropertyFromGroup(g, i, 'x'); o.y = getPropertyFromGroup(g, i, 'y')
        end
        o.alpha = targetAlpha(side)
        o.animSizes = {}
        S.strums[i] = o
        Note.noteWidth[lane] = o.ow; Note.noteHeight[lane] = o.oh
        setPropertyFromGroup(g, i, 'sustainReduce', false)
        setPropertyFromGroup(g, i, 'scrollFactor.x', 1); setPropertyFromGroup(g, i, 'scrollFactor.y', 1)
    end
    return true
end

local function initShaderMode()
    if CFG.mode == 'lua' then return false end
    if shadersEnabled == false then return false end

    local mx, far, near = CFG.shaderMargin or 300, CFG.shaderFar or 800, 150
    local mt = downscroll and far or near
    local mb = downscroll and near or far
    S.cvx0, S.cvx1, S.cvy0, S.cvy1 = -mx, S.W + mx, -mt, S.H + mb
    local r = runHaxeFunction('gxSetup', {S.W + 0.0, S.H + 0.0, mx + 0.0, mt + 0.0, mx + 0.0, mb + 0.0})
    if r ~= true then return false end
    S.hxOK = true
    return true
end

S.errors = 0
local SAFE = 166.67

local function restoreAll()
    PUT, putN = {}, 0
    pcall(runHaxeFunction, 'gxRelease')
    local n = getProperty('notes.length') or 0
    for i = 0, n - 1 do
        local o = S.notes[getPropertyFromGroup('notes', i, 'ID')]
        if o then
            setPropertyFromGroup('notes', i, 'copyX', true); setPropertyFromGroup('notes', i, 'copyY', true)
            setPropertyFromGroup('notes', i, 'copyAngle', true); setPropertyFromGroup('notes', i, 'copyAlpha', true)
            setPropertyFromGroup('notes', i, 'scale.x', o.psx or 0.7); setPropertyFromGroup('notes', i, 'scale.y', o.psy or 0.7)
            if o.isSustainNote and downscroll then setPropertyFromGroup('notes', i, 'flipY', true) end
        end
    end
    for i = 0, 7 do
        local o = S.strums[i]
        if o then
            setPropertyFromGroup('strumLineNotes', i, 'x', o.px0 or 0); setPropertyFromGroup('strumLineNotes', i, 'y', o.py0 or 0)
            setPropertyFromGroup('strumLineNotes', i, 'alpha', o.pa0 or 1); setPropertyFromGroup('strumLineNotes', i, 'angle', 0)
            setPropertyFromGroup('strumLineNotes', i, 'scale.x', o.sx0); setPropertyFromGroup('strumLineNotes', i, 'scale.y', o.sy0)
            setPropertyFromGroup('strumLineNotes', i, 'sustainReduce', true)
        end
    end
    for index, o in ipairs(S.extras) do pcall(runHaxeFunction, 'gxDelStrum', {o.xid + 0.0}) end
    for index, o in ipairs(S.objs) do pcall(setProperty, o.tag .. '.alpha', 0) end
end

local function try(fn, a, b, c)
    local ok, r = pcall(fn, a, b, c)
    if ok then return r end
    S.errors = S.errors + 1
    if S.errors >= 25 and not S.disabled then
        S.disabled = true
        pcall(restoreAll)
    end
    return nil
end

local function refreshGlobals(now)
    Conductor.songPosition = now
    local sp = getProperty('songSpeed') or scrollSpeed or 1
    PlayState.SONG.speed = sp / (playbackRate or 1)
    FlxG.save.data.downscroll = (downscroll == true)
end

local function killNote(o, i)
    o.dead = true
    qset(0, i, 3, 0)
end

local function updateNotes(now, live)
    local step = S.stepMs
    local fresh = {}
    for i = 0, noteCount() - 1 do
        if S.notes[noteId(i)] == nil then fresh[#fresh + 1] = i end
    end
    prefetchInfo(fresh)
    local seen = {}
    for i = 0, noteCount() - 1 do
        local o = S.notes[noteId(i)]
        if o == nil then o = registerNote(i) end
        seen[o.sid] = true
        o.i = i
        if not o.dead then
            local pwas = noteFlag(i, 'wasGoodHit')
            o.tooLate = noteFlag(i, 'tooLate')
            local t = o.strumTime
            if o.isSustainNote then
                local pp = noteFlag(i, 'prevNote.wasGoodHit')
                if o.mustPress then
                    o.prevNote.wasGoodHit = pp and (now >= t - step)
                    o.wasGoodHit = pwas and (now >= t)
                    if o.isLastSustain and now >= t and o.prevNote.wasGoodHit then o.wasGoodHit = true end
                    o.canBeHit = (now >= t) and (now - t < SAFE)
                else
                    o.prevNote.wasGoodHit = (now >= t - step)
                    o.wasGoodHit = (now >= t)
                    o.canBeHit = false
                end
            elseif o.mustPress then
                o.wasGoodHit = pwas
                o.canBeHit = (t > now - SAFE) and (t < now + SAFE)
            else
                o.wasGoodHit = (now >= t)
                o.canBeHit = false
            end
            local dead = o.wasGoodHit
            if (not dead) and o.mustPress and o.tooLate and not o.killed then
                if try(M.kill, o) then o.killed = true; dead = true end
            end
            if dead then
                if (not o.mustPress) and not o.ongoodDone then o.ongoodDone = true; try(M.ongood, o) end
                killNote(o, i)
            else
                local hid = false
                if now <= t then hid = (try(M.show, o) == true) end
                if hid then o.active = false; o.visible = false else o.visible = true; o.active = true end
                if o.tooLate and o.alpha > 0.3 then o.alpha = 0.3 end
                try(M.pos, o)
                shapeAfterPos(o)
                drawPhase(o)
                live[#live + 1] = o
            end
        end
    end
    infoCache = {}
    for id in pairs(S.notes) do
        if not seen[id] then S.notes[id] = nil end
    end
end

local ANIMCODE = {static = 0, pressed = 1, confirm = 2}

local function killStrum(o, i)
    o.dead = true
    qset(1, i, 3, 0)
    qset(1, i, 0, -9999)
    qset(1, i, 1, -9999)
end

local function updateStrums(now, live)
    local g = 'strumLineNotes'
    for i = 0, 7 do
        local o = S.strums[i]

        local nm = strumAnim(i)
        if type(nm) == 'string' then
            o.animation.curAnim.name = nm
            local sz = o.animSizes[nm]
            if sz == nil then
                sz = {getPropertyFromGroup(g, i, 'frameWidth') or o.fw0, getPropertyFromGroup(g, i, 'frameHeight') or o.fh0}
                o.animSizes[nm] = sz
            end
            o.frameWidth, o.frameHeight = sz[1], sz[2]
        end
        if not o.dead then
            try(M.spos, o)
            drawPhase(o)
            if o.mustBeKilled then
                if CFG.keepStartStrums and S.nExtra == 0 then
                    o.pendingKill = true; o.mustBeKilled = false; live[#live + 1] = o
                else
                    killStrum(o, i)
                end
            elseif o.pendingKill and S.nExtra > 0 then
                killStrum(o, i)
            else
                live[#live + 1] = o
            end
        end
    end
    local ex, copy = S.extras, {}
    for k = 1, #ex do copy[k] = ex[k] end
    for index, o in ipairs(copy) do
        local b = S.strums[o.player * 4 + o.ID]
        if b then
            local nm = b.animation.curAnim.name
            o.animation.curAnim.name = nm
            local sz = b.animSizes[nm]
            if sz then o.frameWidth, o.frameHeight = sz[1], sz[2] end
            o.animCode = ANIMCODE[nm] or 0
        end
        try(M.spos, o)
        drawPhase(o)
        if o.mustBeKilled then
            o.dead = true
            for k = 1, #ex do if ex[k] == o then table.remove(ex, k) break end end
            S.strums[100 + o.xid] = nil
            if S.hxOK then pcall(runHaxeFunction, 'gxDelStrum', {o.xid + 0.0}) end
        else
            live[#live + 1] = o
        end
    end
end

local function quadArea(v) return math.abs((v[2] - v[0]) * (v[5] - v[1]) - (v[3] - v[1]) * (v[4] - v[0])) end
local function computeHinv(live)
    local best, bestA = nil, 0
    for k = 1, #live do
        local o = live[k]
        if o.rendermode == 1 and o.flat and o.verticles and o.visible and o.alpha > 0 and not o.screen
            and quadArea(o.verticles) > 4 then
            local a = quadArea(o.flat)
            if a > bestA then best, bestA = o, a end
        end
    end
    if best == nil or bestA < 1 then return nil end
    local v = best.verticles
    local Hm = solveH(best.flat, v)
    if Hm == nil then return nil end
    local Hi = inv3(Hm)
    if Hi == nil then return nil end
    local Hf = {Hm[1], Hm[2], Hm[3], Hm[4], Hm[5], Hm[6], Hm[7], Hm[8], Hm[9]}
    local cx, cy = (v[0] + v[2] + v[4] + v[6]) * 0.25, (v[1] + v[3] + v[5] + v[7]) * 0.25
    if Hi[7] * cx + Hi[8] * cy + Hi[9] < 0 then for k = 1, 9 do Hi[k] = -Hi[k] end end
    return Hi, Hf
end

local fmt = string.format
local function flushExtras()
    if not S.hxOK or #S.extras == 0 then return end
    local pk, n = {}, 0
    for index, o in ipairs(S.extras) do
        local r = o.xr
        if r and not o.virtual then
            local l = o.lastxr
            if not (l and l[1] == r[1] and l[2] == r[2] and l[3] == r[3] and l[4] == r[4] and l[5] == r[5] and l[6] == r[6] and l[7] == r[7]) then
                n = n + 1
                pk[n] = fmt('%d,%.4f,%.4f,%.5f,%.5f,%.4f,%.4f,%d', o.xid, r[1], r[2], r[3], r[4], r[5], r[6], r[7] or 0)
                o.lastxr = r
            end
        end
    end
    if n > 0 then
        local ok = runHaxeFunction('gxSetStrums', {table.concat(pk, ',')})
        if ok == nil then
            S.hxFails = S.hxFails + 1
            if S.hxFails >= 3 then for index, o in ipairs(S.extras) do o.virtual = true end end
        end
    end
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    if S.ready and S.mode == 'shader' then
        PUT, putN = {}, 0
        qset(0, membersIndex, 17, 1)
        qset(0, membersIndex, 18, 1)
        qflush()
    end
end

local function isEasy()
    local dn = difficultyName
    if type(dn) == 'string' and dn ~= '' then return string.lower(dn) == 'easy' end
    return difficulty == 0
end

local function startUp()
    if not initStrums() then return false end
    PlayState.storyDifficulty = 2
    M.reset()

    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteState', {})) == 'table'
    PUT, putN = {}, 0
    Conductor.songPosition = -1
    for i = 0, 7 do
        local o = S.strums[i]
        try(M.spos, o)
        if o.mustBeKilled then
            if CFG.keepStartStrums then o.pendingKill = true; o.mustBeKilled = false else killStrum(o, i) end
        end
    end
    if CFG.enable3D and initShaderMode() then S.mode = 'shader' else S.mode = 'lua' end
    if S.mode == 'shader' then
        readState()
        for i = 0, noteCount() - 1 do
            qset(0, i, 17, 1)
            qset(0, i, 18, 1)
        end
        S.warmLeft = 6
        runHaxeFunction('gxWarm', {true})
    end
    qflush()
    S.ready = true
    return true
end

function onUpdate(elapsed)
    if S.disabled or S.ready then return end
    if (getProperty('strumLineNotes.length') or 0) < 8 then return end
    if CFG.skipOnEasy and isEasy() then
        S.disabled = true
        return
    end
    local ok = pcall(startUp)
    if not ok then
        S.disabled = true
        pcall(restoreAll)
    end
end

function onUpdatePost(elapsed)
    if S.disabled or not S.ready then return end
    local now = getSongPosition() + CFG.timeOffset
    refreshGlobals(now)
    readState()
    readStrumAnims()
    PUT, putN = {}, 0
    local live = {}
    updateNotes(now, live)
    updateStrums(now, live)
    try(M.special, state)
    if S.disabled then return end

    for index, o in ipairs(S.objs) do
        if not o.dead then
            drawPhase(o)
            live[#live + 1] = o
        end
    end

    local Hi, Hm = nil, nil
    if CFG.enable3D and S.mode == 'shader' then Hi, Hm = computeHinv(live) end
    local shN, shS, shE, shID = {}, {}, {}, {}
    for k = 1, #live do
        local o = live[k]
        if flushObj(o, Hi, Hm) then
            if o.xid then shE[#shE + 1] = o.xid elseif o.g == 'notes' then shN[#shN + 1] = o.i; shID[#shID + 1] = o.sid else shS[#shS + 1] = o.i end
        end
    end
    qflush()
    flushExtras()
    local on = (#shN + #shS + #shE) > 0
    if S.mode == 'shader' then
        if S.warmLeft > 0 then
            S.warmLeft = S.warmLeft - 1
            if hxError() then fallbackToLua()
            elseif S.warmLeft == 0 then runHaxeFunction('gxWarm', {false}) end
        end
    end
    if S.mode == 'shader' and (on or S.filterOn) then
        local h = Hi or {1, 0, 0, 0, 1, 0, 0, 0, 1}
        local ok = runHaxeFunction('gxFrame', {on and 1.0 or 0.0, h[1], h[2], h[3], h[4], h[5], h[6], h[7], h[8], h[9]})
        if ok == true then
            local pk = {#shN, #shS, #shE}
            for k = 1, #shN do pk[#pk + 1] = shN[k] end
            for k = 1, #shS do pk[#pk + 1] = shS[k] end
            for k = 1, #shE do pk[#pk + 1] = shE[k] end
            local sig = table.concat(shID, ',') .. '|' .. table.concat(shS, ',') .. '|' .. table.concat(shE, ',')
            if sig ~= S.sig then
                S.sig = sig
                local got = runHaxeFunction('gxAssign', {table.concat(pk, ',')})
                if type(got) == 'number' then
                    local want = #shN + #shS + #shE
                    if got < want then
                        S.assignBad = S.assignBad + 1
                        if S.assignBad >= 30 then
                            fallbackToLua()
                        end
                    else
                        S.assignBad = 0
                    end
                    ok = true
                else
                    ok = got
                end
            end
        end
        if ok == false then
            fallbackToLua()
        elseif ok == nil then
            S.hxFails = S.hxFails + 1
            if S.hxFails >= 3 then fallbackToLua() end
        else
            S.hxFails = 0
        end
        S.filterOn = on
        if on and S.mode == 'shader' then
            S.shaderFrames = S.shaderFrames + 1
            if S.shaderFrames == 12 and not S.shaderChecked then
                S.shaderChecked = true
                if runHaxeFunction('gxCheck') == false then fallbackToLua() end
            end
        end
    end
    if HXOK and S.splashUntil and getSongPosition() < S.splashUntil then runHaxeFunction('gxSplashSync', {}) end
end

function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if S.disabled or not S.ready then return end
    if HXOK and not isSustainNote then
        pcall(runHaxeFunction, 'gxSplashFix', {membersIndex})
        S.splashUntil = getSongPosition() + 1000
    end
    PUT, putN = {}, 0
    local o = S.notes[getPropertyFromGroup('notes', membersIndex, 'ID')]
    if o == nil then o = registerNote(membersIndex) end
    if not o.ongoodDone then o.ongoodDone = true; try(M.ongood, o) end
    qflush()
end

function onBeatHit()
    if S.disabled or not S.ready then return end
    Conductor.songPosition = getSongPosition() + CFG.timeOffset
    if songKey == 'destiny' then try(M.beatHit, state, curBeat) else try(M.beatHit, curBeat) end
end

function onGameOver()
    if inEndPart() then
        setHealth(minHealth)
        return Function_Stop
    end
end

function onDestroy()
    pcall(runHaxeFunction, 'gxRelease')
end

function galaxySettle()
    if S.disabled then return end
    S.disabled = true
    pcall(restoreAll)
end
