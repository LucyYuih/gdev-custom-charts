local songKey = 'destiny'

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
[15894]=1,[66755]=3,[66954]=3,[67152]=3,[67351]=3,[68344]=5,[68543]=5,[68742]=5,[68940]=5,[79470]=15,
[79669]=15,[79868]=15,[80066]=15,
},
[1] = {
[16689]=3,[65960]=2,[66159]=2,[66358]=2,[66556]=2,[80265]=16,[80464]=16,[80662]=16,[80861]=16,
},
[2] = {
[67550]=4,[67748]=4,[67947]=4,[68146]=4,[77881]=13,[78079]=13,[78278]=13,[78477]=13,
},
[3] = {
[16291]=2,[65166]=1,[65364]=1,[65563]=1,[65762]=1,[69139]=6,[69338]=6,[69536]=6,[69735]=6,[78675]=14,
[78874]=14,[79073]=14,[79272]=14,
},
[4] = {
[22252]=4,[73113]=9,[73311]=9,[73510]=9,[73709]=9,[74702]=11,[74901]=11,[75099]=11,[75298]=11,[85828]=19,
[86026]=19,[86225]=19,[86424]=19,
},
[5] = {
[23046]=6,[72318]=8,[72517]=8,[72715]=8,[72914]=8,[86623]=20,[86821]=20,[87020]=20,[87219]=20,
},
[6] = {
[73907]=10,[74106]=10,[74305]=10,[74503]=10,[84238]=17,[84437]=17,[84636]=17,[84834]=17,
},
[7] = {
[22649]=5,[71523]=7,[71722]=7,[71921]=7,[72119]=7,[75497]=12,[75695]=12,[75894]=12,[76093]=12,[85033]=18,
[85232]=18,[85430]=18,[85629]=18,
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
function H.str(v)
    if type(v) == 'number' then
        if v == math.floor(v) and math.abs(v) < 1e15 then return string.format('%d', v) end
        return tostring(v)
    end
    return tostring(v)
end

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
local Paths = {image = function(s) return s end}
local PlayMoving = {oxlist = H.arr({[0] = 50, 162, 274, 386}, 4), poxlist = H.arr({[0] = 690, 802, 914, 1026}, 4)}
function PlayMoving.ease(num, mode)
    if mode == nil then mode = 2 end
    if num > 1 then return 1 end
    if num < 0 then return 0 end
    if mode == 0 then return (FlxMath.fastCos(num * math.pi / 2) * -1 + 1)
    elseif mode == 1 then return (FlxMath.fastSin(num * math.pi / 2) + 1) end
    return (FlxMath.fastCos(num * math.pi) * -1 + 1) / 2
end
local specTimes = H.arr({[0]=0, 65165.56291390731, 65960.26490066228, 66754.96688741725, 67549.66887417222, 68344.37086092719, 69139.07284768215, 71523.17880794706, 72317.88079470203, 73112.582781457, 73907.28476821196, 74701.98675496693, 75496.6887417219, 77880.7947019868, 78675.49668874177, 79470.19867549674, 80264.9006622517, 84238.41059602654, 85033.11258278151, 85827.81456953648, 86622.51655629145}, 21)
local Note = {noteWidth = H.arr({[0] = 110, 110, 110, 110}, 4), noteHeight = H.arr({[0] = 108, 108, 108, 108}, 4), swagWidth = 160 * 0.7}

local NoteObject, RenderPath, rDestiny, mDestiny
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

mDestiny = H.class(nil)
mDestiny.generated = 0
mDestiny.remains = H.arr({[0]=4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, 21)
mDestiny.objs = H.arr({}, 0)
function mDestiny.reset()
  mDestiny.generated = 0
  mDestiny.remains = H.arr({[0]=4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, 21)
  mDestiny.objs = H.arr({}, 0)
end
function mDestiny.pos(daNote)
  if (daNote.strumTime < 12715.23178807947) then
    if (not daNote.mustPress) then
      daNote.alpha = (1 - ((((daNote.strumTime - Conductor.songPosition) - 794.701986755)) / 397.350993377))
      if daNote.isSustainNote then
        daNote.alpha = daNote.alpha * (0.6)
      end
      local ylist = H.arr({[0]=(-40), 160, 560, 760}, 4)
      local y = ylist[daNote.noteData]
      if (daNote.strumTime >= 9536.423841059603) then
        if FlxG.save.data.downscroll then
          y = NoteObject.toWorld(0, (((550 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[daNote.noteData] / 2)))[1]
        else
          y = NoteObject.toWorld(0, (((50 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[daNote.noteData] / 2)))[1]
        end
      elseif (daNote.strumTime > 6357.6158940397345) then
        y = FlxMath.lerp(360, NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[daNote.noteData] / 2))))[1], (((daNote.strumTime - 6357.6158940397345)) / 3178.80794702))
      elseif (daNote.strumTime > 4768.2119205298) then
        y = 360
      elseif (daNote.strumTime > 3178.8079470198672) then
        y = FlxMath.lerp(ylist[daNote.noteData], 360, (((daNote.strumTime - 3178.8079470198672)) / 1589.40397351))
      end
      daNote.z = ((200 / 0.7) + (FlxMath.fastSin((((((daNote.strumTime / 794.701986755) - 1) + (daNote.noteData * 0.5))) * Math.PI)) * 50))
      daNote.wx = (150 + (FlxMath.fastCos((((((daNote.strumTime / 794.701986755) - 1) + (daNote.noteData * 0.5))) * Math.PI)) * 270))
      if (daNote.strumTime > 11125.827814569537) then
        daNote.z = ((200 / 0.7) + (FlxMath.fastSin(((((((daNote.strumTime / 794.701986755) * 2) - 1) + (daNote.noteData * 0.5))) * Math.PI)) * 50))
        daNote.wx = (150 + (FlxMath.fastCos(((((((daNote.strumTime / 794.701986755) * 2) - 1) + (daNote.noteData * 0.5))) * Math.PI)) * 270))
      end
      daNote.wy = y
      local x2 = NoteObject.toScreen((daNote.wx + (Note.noteWidth[daNote.noteData] / 1.4)), daNote.wy, daNote.z)[0]
      local x1 = NoteObject.toScreen((daNote.wx - (Note.noteWidth[daNote.noteData] / 1.4)), daNote.wy, daNote.z)[0]
      if (not daNote.isSustainNote) then
        daNote:setGraphicSize(Std.int((x2 - x1)))
        daNote:updateHitbox()
      end
      daNote.x = x1
      daNote.y = NoteObject.toScreen((daNote.wx - (Note.noteWidth[daNote.noteData] / 1.4)), (daNote.wy - (Note.noteWidth[daNote.noteData] / 1.4)), daNote.z)[1]
      if daNote.isSustainNote then
        local len = Conductor.stepCrochet
        if not daNote.animation.curAnim.name:endsWith("hold") then
          len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
        end
        daNote.renderer = rDestiny.new(0, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.noteData, daNote.width}, 4))
        if (Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) then
          daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
        end
        daNote:pathrender()
      end
    end
  elseif ((daNote.strumTime > 14304) and (((daNote.strumTime < 27019) or (((daNote.strumTime < 27218) and daNote.mustPress))))) then
    local diff = (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))
    diff = ((((((diff + 250)) * ((diff + 250))) * ((diff + 250))) / ((250 * 250))) - 250)
    if FlxG.save.data.downscroll then
      daNote.y = ((550 + diff))
    else
      daNote.y = ((50 - (diff)))
    end
    if (daNote.isSustainNote and daNote.animation.curAnim.name:endsWith("hold")) then
      local diff2 = ((((Conductor.songPosition - daNote.strumTime) - Conductor.stepCrochet)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))
      diff2 = ((((((diff2 + 250)) * ((diff2 + 250))) * ((diff2 + 250))) / ((250 * 250))) - 250)
      local diff3 = Std.int(Math.abs((diff - diff2)))
      if (diff3 == 0) then
        daNote:setGraphicSize(Std.int(daNote.width), 1)
      else
        daNote:setGraphicSize(Std.int(daNote.width), diff3)
      end
      daNote:updateHitbox()
    end
    if (daNote.spec > 0) then
      local poses = H.arr({[0]=H.arr({}, 0), H.arr({[0]=168, 150}, 2), H.arr({[0]=468, 360}, 2), H.arr({[0]=168, 570}, 2), H.arr({[0]=808, 150}, 2), H.arr({[0]=1108, 360}, 2), H.arr({[0]=808, 570}, 2)}, 7)
      if daNote.isEnd then
        daNote.scale:set(0.5, 0.5)
        daNote:updateHitbox()
        daNote.x = (poses[daNote.spec][0] - (((daNote.width + daNote.offset.x)) / 2))
        daNote.y = (poses[daNote.spec][1] - (((daNote.height + daNote.offset.y)) / 2))
        daNote.z = 250
        daNote.alpha = ((((Conductor.songPosition - daNote.strumTime) + 794.701986755)) / 397.350993377)
      elseif daNote.isSustainNote then
        local sw1 = daNote.noteData
        if sw1 == 0 then
          daNote.animation:play("purplehold")
        elseif sw1 == 1 then
          daNote.animation:play("bluehold")
        elseif sw1 == 2 then
          daNote.animation:play("greenhold")
        elseif sw1 == 3 then
          daNote.animation:play("redhold")
        end
        daNote.z = 280
        daNote.alpha = (((((((Conductor.songPosition - daNote.strumTime) + (Conductor.stepCrochet * ((daNote.sustainOrder + 1)))) + 794.701986755)) / 397.350993377)) * 0.8)
        if (Conductor.songPosition > ((daNote.strumTime - (Conductor.stepCrochet * ((daNote.sustainOrder + 1)))) - 397.350993377)) then
          daNote.alpha = 0.8
        end
        daNote.renderer = RenderPath.new(0, H.arr({[0]=daNote.sustainOrder, daNote.sustainLength, poses[daNote.spec][0], poses[daNote.spec][1], 90}, 5))
        if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
          daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / Conductor.stepCrochet))
        end
        daNote:pathrender()
      else
        local sc = (((1 + (((daNote.strumTime - Conductor.songPosition)) / 397.350993377))) * 0.7)
        if (Conductor.songPosition > daNote.strumTime) then
          sc = 0.7
        end
        daNote.scale:set(sc, sc)
        daNote.x = (poses[daNote.spec][0] - (daNote.width / 2))
        daNote.y = (poses[daNote.spec][1] - (daNote.height / 2))
        daNote.z = 200
        daNote.alpha = (1 - (((daNote.strumTime - Conductor.songPosition)) / 794.701986755))
      end
    end
  elseif ((daNote.strumTime >= 27019) and (((daNote.strumTime < 39734) or (((daNote.strumTime < 39835) and daNote.mustPress))))) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    daNote.wx = ((100 + (320 * daNote.noteData)) + (FlxMath.fastSin(((((daNote.strumTime / 794.701986755) + daNote.noteData)) * Math.PI)) * 150))
    daNote.z = ((200 / 0.7) + (FlxMath.fastCos(((((daNote.strumTime / 794.701986755) + daNote.noteData)) * Math.PI)) * 50))
    if FlxG.save.data.downscroll then
      daNote.wy = ((670 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    else
      daNote.wy = ((50 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
    daNote:scaleW()
    if daNote.isSustainNote then
      daNote.renderer = rDestiny.new(1, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), daNote.strumTime, daNote.noteData, daNote.width}, 4))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / Conductor.stepCrochet))
      end
      daNote:pathrender()
    end
  elseif ((daNote.strumTime >= 39735) and (daNote.strumTime < 65165)) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.36 or 0.6)
    end
    local spins = H.arr({[0]=H.arr({[0]=0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5}, 49), H.arr({[0]=0, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5}, 49), H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, 49), H.arr({[0]=640, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640}, 49), H.arr({[0]=360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720}, 49), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7)}, 49)}, 6)
    local st = (((Conductor.songPosition - 39735.09933774834)) / 397.350993377)
    if (Conductor.songPosition < 39735.09933774834) then
      st = 0
    end
    local round = Std.int(Math.floor((st / 4)))
    local non = H.arr({}, 0)
    if (H.mod(st, 4) > 3.9) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 3)] = spins[i][((round * 3) + 3)] * (PlayMoving.ease((((H.mod(st, 4) - 3.9)) * 10), 1))
        end
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 4)))
      end
    elseif (H.mod(st, 4) >= 3) then
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 3)))
      end
    elseif (H.mod(st, 4) > 2.9) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 2)] = spins[i][((round * 3) + 2)] * (PlayMoving.ease((((H.mod(st, 4) - 2.9)) * 10), 1))
        end
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 3)))
      end
    elseif (H.mod(st, 4) >= 1.5) then
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 2)))
      end
    elseif (H.mod(st, 4) > 1.4) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 1)] = spins[i][((round * 3) + 1)] * (PlayMoving.ease((((H.mod(st, 4) - 1.4)) * 10), 1))
        end
        non:push(spins[i]:slice(((round < 2) and 0 or ((Std.int(Math.floor((round / 2))) * 6) + 1)), ((round * 3) + 2)))
      end
    else
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((round < 2) and 0 or ((Std.int(Math.floor((round / 2))) * 6) + 1)), ((round * 3) + 1)))
      end
    end
    local x = (640 - (daNote.width * 0.35))
    local y = (360 - (daNote.height * 0.35))
    local sw2 = daNote.noteData
    if sw2 == 0 then
      x = x + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
    elseif sw2 == 1 then
      y = y - ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
    elseif sw2 == 2 then
      y = y + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
    elseif sw2 == 3 then
      x = x - ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
    end
    local w = (daNote.width * 0.7)
    local h = (daNote.height * 0.7)
    local tri = NoteObject.multiTriangles(x, y, (200 / 0.7), w, h, non[0], non[1], non[2], non[3], non[4], non[5])
    daNote:render(tri[0], tri[1])
  elseif ((daNote.strumTime >= 65165) and (daNote.strumTime < 90503)) then
    if (not daNote.mustPress) then
      daNote.alpha = (daNote.isSustainNote and 0.48 or 0.8)
    end
    local st = (((Conductor.songPosition - 65165.56291390731)) / 397.350993377)
    if daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rDestiny.new(2, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData}, 4))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      local time = daNote.strumTime
      if (daNote.spec ~= 0) then
        time = specTimes[daNote.spec]
        if ((H.mod(((daNote.strumTime / 397.350993377)), 2) < 1.2) or (H.mod(((daNote.strumTime / 397.350993377)), 2) > 1.8)) then
          daNote.alpha = 0
        end
      end
      local mst = (((time - 65165.56291390731)) / 397.350993377)
      daNote.wx = (640 + (300 * FlxMath.fastCos(((time / 794.701986755) * Math.PI))))
      daNote.wy = (360 + (200 * FlxMath.fastSin(((time / 794.701986755) * Math.PI))))
      if (mst >= 32) then
        daNote.wx = (190 + (300 * daNote.noteData))
        daNote.wy = (360 + (400 * FlxMath.fastSin(((time / 794.701986755) * Math.PI))))
      end
      local group = Math.floor((Math.floor((mst / 2)) - (st / 2)))
      if (daNote.spec == 0) then
        group = group + (H.mod(((mst / 2)), 1))
      end
      if (((((((st > 12) and (st < 16))) or (((st > 28) and (st < 32)))) or (((st > 40) and (st < 48)))) or (((st > 56) and (st < 64)))) or (st < 0)) then
        daNote.z = (200 + ((1050 * ((mst - st))) / 2))
      elseif (H.mod(st, 2) > 1.5) then
        daNote.z = (((200 + (1050 * group)) + 50) + (2000 * ((2 - H.mod(st, 2)))))
      else
        group = group + (1)
        daNote.z = ((200 + (1050 * group)) + ((50 * ((1.5 - H.mod(st, 2)))) / 1.5))
      end
      daNote:scaleW()
    end
  elseif ((daNote.strumTime >= 90596) and (daNote.strumTime < 115828)) then
    if daNote.isSustainNote then
      daNote.z = 300
      if (Conductor.songPosition > 103311.25827814577) then
        daNote.z = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(((Conductor.songPosition + (daNote.sustainOrder * Conductor.stepCrochet))), 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
      end
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rDestiny.new(3, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, daNote.sustainOrder, ((daNote.mustPress and 1 or 0))}, 6))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
    else
      local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
      if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
        ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
      end
      if (Conductor.songPosition < 90596.02649006629) then
        ang = 0
      end
      local x = (160 * ((1.5 - daNote.noteData)))
      local y = (((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))) * ((daNote.mustPress and 1 or (-1))))
      daNote.wx = ((640 - (FlxMath.fastCos(ang) * x)) - (FlxMath.fastSin(ang) * y))
      daNote.wy = ((360 - (FlxMath.fastSin(ang) * x)) + (FlxMath.fastCos(ang) * y))
      daNote.z = 300
      if (Conductor.songPosition > 103311.25827814577) then
        daNote.z = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(Conductor.songPosition, 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
      end
      daNote:scaleW()
    end
  elseif (daNote.strumTime > 116026) then
    if daNote.isSustainNote then
      local len = Conductor.stepCrochet
      if (not daNote.animation.curAnim.name:endsWith("hold")) then
        len = len / ((((Conductor.stepCrochet / 100) * 1.5) * PlayState.SONG.speed))
      end
      daNote.renderer = rDestiny.new(4, H.arr({[0]=(daNote.strumTime - Conductor.stepCrochet), ((daNote.strumTime - Conductor.stepCrochet) + len), daNote.width, daNote.noteData, ((daNote.mustPress and 1 or 0))}, 5))
      if ((Conductor.songPosition > (daNote.strumTime - Conductor.stepCrochet)) and (((not daNote.mustPress) or ((daNote.wasGoodHit or ((daNote.prevNote.wasGoodHit and (not daNote.canBeHit)))))))) then
        daNote.renderer.bili = (1 - ((((Conductor.songPosition - daNote.strumTime) + Conductor.stepCrochet)) / len))
      end
      daNote:pathrender()
      local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
      if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
        ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
      end
      if (Conductor.songPosition < 116026.49006622526) then
        ang = 0
      end
      daNote.z = ((200 / 0.7) - (FlxMath.fastSin(ang) * ((daNote.mustPress and 100 or (-100)))))
    else
      local x = NoteObject.toWorld((daNote.mustPress and 1040 or 240), 360)[0]
      daNote.wy = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and ((550 + (Note.noteHeight[daNote.noteData] / 2))) or ((50 + (Note.noteHeight[daNote.noteData] / 2))))) + ((((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1))))))[1]
      local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
      if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
        ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
      end
      if (Conductor.songPosition < 116026.49006622526) then
        ang = 0
      end
      daNote.z = ((200 / 0.7) - (FlxMath.fastSin(ang) * ((daNote.mustPress and 100 or (-100)))))
      daNote.wx = ((640 + (FlxMath.fastCos(ang) * ((x - 640)))) + (160 * ((daNote.noteData - 1.5))))
      if daNote.isEnd then
        daNote.offsetWhenDraw = false
      end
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
function mDestiny.spos(dastrum)
  if (Conductor.songPosition < 12715.23178807947) then
    if (dastrum.player == 0) then
      local ylist = H.arr({[0]=(-40), 160, 560, 760}, 4)
      local y = ylist[dastrum.ID]
      if (Conductor.songPosition > 9536.423841059603) then
        y = NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[dastrum.ID] / 2))))[1]
      elseif (Conductor.songPosition > 6357.6158940397345) then
        y = FlxMath.lerp(360, NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[dastrum.ID] / 2))))[1], (((Conductor.songPosition - 6357.6158940397345)) / 3178.80794702))
      elseif (Conductor.songPosition > 4768.2119205298) then
        y = 360
      elseif (Conductor.songPosition > 3178.8079470198672) then
        y = FlxMath.lerp(ylist[dastrum.ID], 360, (((Conductor.songPosition - 3178.8079470198672)) / 1589.40397351))
      end
      dastrum.z = ((200 / 0.7) + (FlxMath.fastSin((((((Conductor.songPosition / 794.701986755) - 1) + (dastrum.ID * 0.5))) * Math.PI)) * 50))
      dastrum.wx = (150 + (FlxMath.fastCos((((((Conductor.songPosition / 794.701986755) - 1) + (dastrum.ID * 0.5))) * Math.PI)) * 270))
      if (Conductor.songPosition > 11125.827814569537) then
        dastrum.z = ((200 / 0.7) + (FlxMath.fastSin(((((((Conductor.songPosition / 794.701986755) * 2) - 1) + (dastrum.ID * 0.5))) * Math.PI)) * 50))
        dastrum.wx = (150 + (FlxMath.fastCos(((((((Conductor.songPosition / 794.701986755) * 2) - 1) + (dastrum.ID * 0.5))) * Math.PI)) * 270))
      end
      dastrum.wy = y
      local x2 = NoteObject.toScreen((dastrum.wx + (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.wy, dastrum.z)[0]
      local x1 = NoteObject.toScreen((dastrum.wx - (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.wy, dastrum.z)[0]
      dastrum:setGraphicSize(Std.int((x2 - x1)))
      dastrum:updateHitbox()
      dastrum.x = x1
      dastrum.y = NoteObject.toScreen((dastrum.wx - (Note.noteWidth[dastrum.ID] / 1.4)), (dastrum.wy - (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.z)[1]
      dastrum.spec = (-1)
    end
  end
  if ((Conductor.songPosition > 12715.23178807947) and (Conductor.songPosition <= 13907.2847682)) then
    if (dastrum.spec == (-1)) then
      dastrum.wy = (NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[dastrum.ID] / 2))))[1] + ((((Conductor.songPosition - 12715.23178807947)) * ((Conductor.songPosition - 12715.23178807947))) / 500))
      local x2 = NoteObject.toScreen((dastrum.wx + (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.wy, dastrum.z)[0]
      local x1 = NoteObject.toScreen((dastrum.wx - (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.wy, dastrum.z)[0]
      dastrum:setGraphicSize(Std.int((x2 - x1)))
      dastrum:updateHitbox()
      dastrum.x = x1
      dastrum.y = NoteObject.toScreen((dastrum.wx - (Note.noteWidth[dastrum.ID] / 1.4)), (dastrum.wy - (Note.noteWidth[dastrum.ID] / 1.4)), dastrum.z)[1]
      if (dastrum.y >= FlxG.height) then
        dastrum.mustBeKilled = true
      end
    elseif (dastrum.player == 0) then
      if FlxG.save.data.downscroll then
        dastrum.y = (550 + (PlayMoving.ease((((13907.2847682 - Conductor.songPosition)) / 397.350993377), 0) * ((FlxG.height - 550))))
      else
        dastrum.y = (50 + (PlayMoving.ease((((13907.2847682 - Conductor.songPosition)) / 397.350993377), 0) * (((-dastrum.height) - 50))))
      end
    end
  elseif (((Conductor.songPosition > 14304.635761589405) and (Conductor.songPosition <= 26622.516556291383)) and (dastrum.spec > 0)) then
    local times = H.arr({[0]=0, 15894.039735099339, 16291.390728476823, 16688.741721854305, 22251.65562913907, 22649.006622516554, 23046.357615894038}, 7)
    local holds = H.arr({[0]=0, 1, 1, 1.5, 1, 1, 1.5}, 7)
    dastrum.alpha = ((((Conductor.songPosition - times[dastrum.spec]) + 794.701986755)) / 397.350993377)
    if (Conductor.songPosition > (times[dastrum.spec] + (397.350993377 * holds[dastrum.spec]))) then
      dastrum.mustBeKilled = true
    end
  elseif ((Conductor.songPosition >= 27019.867549668867) and (Conductor.songPosition < 39635.09933774834)) then
    if (dastrum.spec == 1) then
      dastrum.alpha = dastrum.alpha + (0.05)
      dastrum.wx = ((100 + (320 * dastrum.ID)) + (FlxMath.fastSin(((((Conductor.songPosition / 794.701986755) + dastrum.ID)) * Math.PI)) * 150))
      dastrum.z = ((200 / 0.7) + (FlxMath.fastCos(((((Conductor.songPosition / 794.701986755) + dastrum.ID)) * Math.PI)) * 50))
      dastrum:scaleW()
    else
      dastrum.y = (((FlxG.save.data.downscroll and 550 or 50)) + ((((Conductor.songPosition - 27019.867549668867)) * ((Conductor.songPosition - 27019.867549668867))) / 500))
      dastrum.angle = dastrum.angle + (((dastrum.player == 0) and (-3) or 3))
      if (dastrum.y >= FlxG.height) then
        dastrum.mustBeKilled = true
      end
    end
  elseif ((Conductor.songPosition >= 39635.09933774834) and (Conductor.songPosition < 39735.09933774834)) then
    dastrum.wx = FlxMath.lerp(((100 + (320 * dastrum.ID)) + (FlxMath.fastSin((dastrum.ID * Math.PI)) * 150)), 640, (((Conductor.songPosition - 39635.09933774834)) / 100))
    dastrum.wy = FlxMath.lerp((FlxG.save.data.downscroll and 670 or 50), 360, (((Conductor.songPosition - 39635.09933774834)) / 100))
    dastrum.z = FlxMath.lerp(((200 / 0.7) + (FlxMath.fastCos((dastrum.ID * Math.PI)) * 50)), (200 / 0.7), (((Conductor.songPosition - 39635.09933774834)) / 100))
    dastrum:scaleW()
  elseif ((Conductor.songPosition >= 39735.09933774834) and (Conductor.songPosition < 65165.56291390731)) then
    dastrum.z = (200 / 0.7)
    local spins = H.arr({[0]=H.arr({[0]=0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, 0, (-30), 0, 30, 0, 0, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5, (-20), (-10), 5, 20, 0, 5}, 49), H.arr({[0]=0, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 20, 0, (-20), 15, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5, (-15), 0, 0, 0, 15, 5}, 49), H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, 49), H.arr({[0]=640, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 640, 640, 1280, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640, 1280, 640, 640, 1280, 1280, 640}, 49), H.arr({[0]=360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 360, 720, 360, 720, 360, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720, 360, 720, 720, 360, 360, 720}, 49), H.arr({[0]=(200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7), (200 / 0.7)}, 49)}, 6)
    local st = (((Conductor.songPosition - 39735.09933774834)) / 397.350993377)
    local round = Std.int(Math.floor((st / 4)))
    local non = H.arr({}, 0)
    if (H.mod(st, 4) > 3.9) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 3)] = spins[i][((round * 3) + 3)] * (PlayMoving.ease((((H.mod(st, 4) - 3.9)) * 10), 1))
        end
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 4)))
      end
    elseif (H.mod(st, 4) >= 3) then
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 3)))
      end
    elseif (H.mod(st, 4) > 2.9) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 2)] = spins[i][((round * 3) + 2)] * (PlayMoving.ease((((H.mod(st, 4) - 2.9)) * 10), 1))
        end
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 3)))
      end
    elseif (H.mod(st, 4) >= 1.5) then
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((Std.int(Math.floor((round / 2))) * 6) + 1), ((round * 3) + 2)))
      end
    elseif (H.mod(st, 4) > 1.4) then
      for i = 0, (6) - 1 do
        if (i < 3) then
          spins[i][((round * 3) + 1)] = spins[i][((round * 3) + 1)] * (PlayMoving.ease((((H.mod(st, 4) - 1.4)) * 10), 1))
        end
        non:push(spins[i]:slice(((round < 2) and 0 or ((Std.int(Math.floor((round / 2))) * 6) + 1)), ((round * 3) + 2)))
      end
    else
      for i = 0, (6) - 1 do
        non:push(spins[i]:slice(((round < 2) and 0 or ((Std.int(Math.floor((round / 2))) * 6) + 1)), ((round * 3) + 1)))
      end
    end
    local x = (640 - (dastrum.width * 0.35))
    local y = (360 - (dastrum.height * 0.35))
    local w = (dastrum.width * 0.7)
    local h = (dastrum.height * 0.7)
    if (dastrum.animation.curAnim.name == "confirm") then
      x = x - (((((238 - 157)) / 2) * 0.7))
      y = y - (((((235 - 154)) / 2) * 0.7))
      w = w * ((238 / 157))
      h = h * ((235 / 154))
    end
    local tri = NoteObject.multiTriangles(x, y, (200 / 0.7), w, h, non[0], non[1], non[2], non[3], non[4], non[5])
    dastrum:render(tri[0], tri[1])
  elseif ((Conductor.songPosition >= 65165.56291390731) and (Conductor.songPosition < 65265.56291390731)) then
    dastrum.alpha = (((65265.56291390731 - Conductor.songPosition)) / 100)
  elseif ((Conductor.songPosition >= 65265.56291390731) and (Conductor.songPosition < 90596.02649006629)) then
    dastrum.rendermode = 0
    if (Conductor.songPosition > 79470.19867549674) then
      dastrum.wx = (190 + (300 * dastrum.ID))
      dastrum.wy = (360 + (400 * FlxMath.fastSin(((Conductor.songPosition / 794.701986755) * Math.PI))))
    else
      dastrum.wx = (640 + (300 * FlxMath.fastCos(((Conductor.songPosition / 794.701986755) * Math.PI))))
      dastrum.wy = (360 + (200 * FlxMath.fastSin(((Conductor.songPosition / 794.701986755) * Math.PI))))
    end
    dastrum.z = 200
    if ((Conductor.songPosition > 69933.77483443712) and (Conductor.songPosition < 71523.17880794706)) then
      dastrum.alpha = 0.1
    elseif ((Conductor.songPosition > 69833.77483443712) and (Conductor.songPosition < 69933.77483443712)) then
      dastrum.alpha = (((Conductor.songPosition - 69833.77483443712)) / 1000)
    elseif ((Conductor.songPosition > 76291.39072847686) and (Conductor.songPosition < 77880.7947019868)) then
      dastrum.alpha = 0.1
    elseif ((Conductor.songPosition > 76191.39072847686) and (Conductor.songPosition < 76291.39072847686)) then
      dastrum.alpha = (((Conductor.songPosition - 76191.39072847686)) / 1000)
    elseif ((Conductor.songPosition > 81059.60264900667) and (Conductor.songPosition < 84238.41059602654)) then
      dastrum.alpha = 0.4
    elseif ((Conductor.songPosition > 80959.60264900667) and (Conductor.songPosition < 81059.60264900667)) then
      dastrum.alpha = (((Conductor.songPosition - 80959.60264900667)) / 250)
    elseif ((Conductor.songPosition > 87417.21854304642) and (Conductor.songPosition < 90596.02649006629)) then
      dastrum.alpha = 0.4
    elseif ((Conductor.songPosition > 87317.21854304642) and (Conductor.songPosition < 87417.21854304642)) then
      dastrum.alpha = (((Conductor.songPosition - 87317.21854304642)) / 250)
    else
      dastrum.alpha = 0
    end
    dastrum:scaleW()
  elseif ((Conductor.songPosition > 90596.02649006629) and (Conductor.songPosition < 115926.49006622526)) then
    if (dastrum.spec == 0) then
      dastrum.alpha = 1
      if (Conductor.songPosition < 90696.02649006629) then
        dastrum.alpha = (((Conductor.songPosition - 90596.02649006629)) / 100)
      end
      dastrum.z = 300
      if (Conductor.songPosition > 103311.25827814577) then
        dastrum.z = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(Conductor.songPosition, 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
      end
      if (dastrum.player == 1) then
        if (Conductor.songPosition < 90696.02649006629) then
          dastrum.alpha = (((Conductor.songPosition - 90596.02649006629)) / 100)
        end
        local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
        if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
          ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
        end
        dastrum.wx = (640 + ((160 * ((dastrum.ID - 1.5))) * FlxMath.fastCos(ang)))
        dastrum.wy = (360 + ((160 * ((dastrum.ID - 1.5))) * FlxMath.fastSin(ang)))
        dastrum:scaleW()
      else
        dastrum.alpha = dastrum.alpha * (0.8)
        local ang = ((H.mod(Conductor.songPosition, 794.701986755)) / 794.701986755)
        dastrum.wx = (640 + (500 * FlxMath.fastSin(((ang * 2) * Math.PI))))
        dastrum.wy = (360 - (500 * FlxMath.fastCos(((ang * 2) * Math.PI))))
        dastrum.angle = (ang * 360)
        dastrum:scaleW()
      end
    else
      dastrum.z = dastrum.z + (10)
      dastrum:scaleW()
      if (dastrum.z > 10000) then
        dastrum.mustBeKilled = true
      end
    end
  elseif (Conductor.songPosition > 115926.49006622526) then
    if (dastrum.spec == (-1)) then
      dastrum.alpha = 1
      if (Conductor.songPosition < 116026.49006622526) then
        dastrum.alpha = (((Conductor.songPosition - 115926.49006622526)) / 100)
      end
      local x = NoteObject.toWorld(((dastrum.player == 1) and 1040 or 240), 360)[0]
      dastrum.wy = NoteObject.toWorld(640, (FlxG.save.data.downscroll and ((550 + (Note.noteHeight[dastrum.ID] / 2))) or ((50 + (Note.noteHeight[dastrum.ID] / 2)))))[1]
      local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
      if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
        ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
      end
      dastrum.z = ((200 / 0.7) - (FlxMath.fastSin(ang) * (((dastrum.player == 1) and 100 or (-100)))))
      dastrum.wx = ((640 + (FlxMath.fastCos(ang) * ((x - 640)))) + (160 * ((dastrum.ID - 1.5))))
      dastrum:scaleW()
    elseif (dastrum.spec == (-2)) then
      dastrum.alpha = 1
      if (Conductor.songPosition < 116026.49006622526) then
        dastrum.alpha = (((Conductor.songPosition - 115926.49006622526)) / 100)
      end
      dastrum.alpha = dastrum.alpha * (0.8)
      dastrum.x = (640 - (dastrum.width / 2))
      dastrum.y = (360 - (dastrum.height / 2))
      local ang = ((H.mod(Conductor.songPosition, 794.701986755)) / 794.701986755)
      dastrum.angle = ((Math.floor((ang * 48)) / 48) * 360)
    elseif (dastrum.spec == (-3)) then
      dastrum.alpha = 1
      if (Conductor.songPosition < 116026.49006622526) then
        dastrum.alpha = (((Conductor.songPosition - 115926.49006622526)) / 100)
      end
      dastrum.alpha = dastrum.alpha * (0.6)
      local ang = ((H.mod(Conductor.songPosition, 16.5562913907)) / 16.5562913907)
      ang = (Math.floor((ang * 48)) / 48)
      dastrum.x = ((640 + (150 * FlxMath.fastSin(((ang * 2) * Math.PI)))) - (dastrum.width / 2))
      dastrum.y = ((360 - (150 * FlxMath.fastCos(((ang * 2) * Math.PI)))) - (dastrum.height / 2))
      dastrum.angle = (ang * 360)
    else
      if (dastrum.player == 1) then
        local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
        if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
          ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
        end
        dastrum.wx = (640 + ((160 * ((dastrum.ID - 1.5))) * FlxMath.fastCos(ang)))
        dastrum.wy = (360 + ((160 * ((dastrum.ID - 1.5))) * FlxMath.fastSin(ang)))
        dastrum:scaleW()
      else
        local ang = ((H.mod(Conductor.songPosition, 794.701986755)) / 794.701986755)
        dastrum.wx = (640 + (500 * FlxMath.fastSin(((ang * 2) * Math.PI))))
        dastrum.wy = (360 - (500 * FlxMath.fastCos(((ang * 2) * Math.PI))))
        dastrum.angle = (ang * 360)
        dastrum:scaleW()
      end
      if (Conductor.songPosition > 116026.49006622526) then
        dastrum.z = dastrum.z + (10)
      end
      dastrum:scaleW()
      if (dastrum.z > 10000) then
        dastrum.mustBeKilled = true
      end
    end
  end
end
function mDestiny.show(daNote)
  if (daNote.strumTime < 9537) then
    return ((daNote.strumTime - Conductor.songPosition) > 1192.05298013)
  else
    if FlxG.save.data.downscroll then
      return (daNote.y < (-daNote.height))
    else
      return (daNote.y > FlxG.height)
    end
  end
end
function mDestiny.kill(daNote)
  if (((daNote.strumTime > 14304) and (daNote.strumTime < 27020)) and (daNote.spec > 0)) then
    return true
  elseif ((daNote.strumTime >= 39735) and (daNote.strumTime < 65165)) then
    return (Conductor.songPosition > 65165.56291390731)
  elseif ((daNote.strumTime >= 65165) and (daNote.strumTime < 90503)) then
    if (daNote.spec ~= 0) then
      mDestiny.remains[daNote.spec] = mDestiny.remains[daNote.spec] - (1)
    end
    return true
  elseif ((daNote.strumTime >= 90596) and (daNote.strumTime < 115828)) then
    return (Conductor.songPosition > 116026.49006622526)
  else
    if FlxG.save.data.downscroll then
      return (daNote.y > FlxG.height)
    else
      return (daNote.y < (-daNote.height))
    end
  end
end
function mDestiny.ongood(daNote)
  if ((daNote.strumTime >= 65165) and (daNote.strumTime < 90502)) then
    if (daNote.spec ~= 0) then
      mDestiny.remains[daNote.spec] = mDestiny.remains[daNote.spec] - (1)
    end
  end
end
function mDestiny.special(state)
  if ((Conductor.songPosition > 13509.933774834437) and (mDestiny.generated < 1)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(0, i)
      ar.y = FlxG.height
    end
    mDestiny.generated = 1
  end
  if ((Conductor.songPosition > 14304.635761589405) and (mDestiny.generated < 2)) then
    for i = 1, (7) - 1 do
      local poses = H.arr({[0]=H.arr({}, 0), H.arr({[0]=168, 150}, 2), H.arr({[0]=468, 360}, 2), H.arr({[0]=168, 570}, 2), H.arr({[0]=808, 150}, 2), H.arr({[0]=1108, 360}, 2), H.arr({[0]=808, 570}, 2)}, 7)
      local ids = H.arr({[0]=0, 0, 3, 1, 0, 3, 1}, 7)
      local ar = state:generateStaticArrow(((i < 4) and 0 or 1), ids[i], "null", i)
      ar.x = (poses[i][0] - (ar.width / 2))
      ar.y = (poses[i][1] - (ar.height / 2))
      ar.z = 250
      ar.alpha = 0
    end
    mDestiny.generated = 2
  end
  if ((Conductor.songPosition > 27019.867549668867) and (mDestiny.generated < 3)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 1)
      ar.wy = (FlxG.save.data.downscroll and 670 or 50)
      ar.alpha = 0
    end
    mDestiny.generated = 3
  end
  if ((Conductor.songPosition >= 63576.15894039738) and (Conductor.songPosition < 90502.53213868335)) then
    if (mDestiny.generated < 4) then
      for i = 1, (21) - 1 do
        local nobj = NoteObject.new(0, 0)
        nobj.spec = i
        mDestiny.objs:push(nobj)
        state:addObject(nobj)
      end
      mDestiny.generated = 4
    end
    local it3 = mDestiny.objs
    local ix3 = 0
    while ix3 < it3.n do
      local daNote = it3[ix3]
      ix3 = ix3 + 1
      local st = (((Conductor.songPosition - 65165.56291390731)) / 397.350993377)
      local datas = H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 0, 1, 2, 3, 0, 1}, 21)
      daNote:loadGraphic(Paths.image((H.str("num") .. H.str(mDestiny.remains[daNote.spec]))))
      daNote.strumTime = 0
      local time = specTimes[daNote.spec]
      local mst = (((time - 65165.56291390731)) / 397.350993377)
      daNote.wx = (640 + (300 * FlxMath.fastCos(((time / 794.701986755) * Math.PI))))
      daNote.wy = (360 + (200 * FlxMath.fastSin(((time / 794.701986755) * Math.PI))))
      if (mst >= 32) then
        daNote.wx = (190 + (300 * datas[daNote.spec]))
        daNote.wy = (360 + (400 * FlxMath.fastSin(((time / 794.701986755) * Math.PI))))
      end
      local group = Math.floor((Math.floor((mst / 2)) - (st / 2)))
      if (((((((st > 12) and (st < 16))) or (((st > 28) and (st < 32)))) or (((st > 40) and (st < 48)))) or (((st > 56) and (st < 64)))) or (st < 0)) then
        daNote.z = (200 + ((1050 * ((mst - st))) / 2))
      elseif (H.mod(st, 2) > 1.5) then
        daNote.z = (((200 + (1050 * group)) + 50) + (2000 * ((2 - H.mod(st, 2)))))
      else
        group = group + (1)
        daNote.z = ((200 + (1050 * group)) + ((50 * ((1.5 - H.mod(st, 2)))) / 1.5))
      end
      daNote:scaleW()
      daNote.z = daNote.z - (100)
      if (mDestiny.remains[daNote.spec] <= 0) then
        state:destroyObject(daNote)
        mDestiny.objs:remove(daNote)
      end
    end
  end
  if ((Conductor.songPosition > 90596.02649006629) and (mDestiny.generated < 5)) then
    for i = 0, (4) - 1 do
      local ar = state:generateStaticArrow(1, i, "null", 0)
      ar.alpha = 0
    end
    local ar = state:generateStaticArrow(0, 2, "null", 0)
    ar.alpha = 0.4
    mDestiny.generated = 5
  end
  if ((Conductor.songPosition > 115926.49006622526) and (mDestiny.generated < 6)) then
    for i = 0, (8) - 1 do
      local ar = state:generateStaticArrow(((i < 4) and 0 or 1), H.mod(i, 4), "null", (-1))
      ar.y = FlxG.height
    end
    local ar = state:generateStaticArrow(0, 2, "null", (-2))
    ar.alpha = 0.8
    ar = state:generateStaticArrow(0, 2, "null", (-3))
    ar.alpha = 0.6
    mDestiny.generated = 6
  end
end
function mDestiny.beatHit(state, curBeat)
  if ((curBeat >= 36) and (curBeat < 100)) then
    if (state.camZooming and (FlxG.camera.zoom < 1.35)) then
      FlxG.camera.zoom = FlxG.camera.zoom + (0.015)
      state.camHUD.zoom = state.camHUD.zoom + (0.03)
    end
  end
end

rDestiny = H.class(RenderPath)
function rDestiny:start(head, tail)
  local uvt = H.arr({[0]=0, head, 1, head, 0, tail, 1, tail}, 8)
  local sw1 = self.mode
  if sw1 == 0 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local ylist = H.arr({[0]=(-40), 160, 560, 760}, 4)
    local y = ylist[Std.int(self.par[2])]
    local y2 = ylist[Std.int(self.par[2])]
    if (stime >= 9536.423841059603) then
      if FlxG.save.data.downscroll then
        y = NoteObject.toWorld(0, (((550 + (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[Std.int(self.par[2])] / 2)))[1]
      else
        y = NoteObject.toWorld(0, (((50 - (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[Std.int(self.par[2])] / 2)))[1]
      end
    elseif (stime > 6357.6158940397345) then
      y = FlxMath.lerp(360, NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[Std.int(self.par[2])] / 2))))[1], (((stime - 6357.6158940397345)) / 3178.80794702))
    elseif (stime > 4768.2119205298) then
      y = 360
    elseif (stime > 3178.8079470198672) then
      y = FlxMath.lerp(ylist[Std.int(self.par[2])], 360, (((stime - 3178.8079470198672)) / 1589.40397351))
    end
    if (etime > 9536.423841059603) then
      if FlxG.save.data.downscroll then
        y2 = NoteObject.toWorld(0, (((550 + (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[Std.int(self.par[2])] / 2)))[1]
      else
        y2 = NoteObject.toWorld(0, (((50 - (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))) + (Note.noteHeight[Std.int(self.par[2])] / 2)))[1]
      end
    elseif (etime > 6357.6158940397345) then
      y2 = FlxMath.lerp(360, NoteObject.toWorld(0, (FlxG.save.data.downscroll and 550 or (50 + (Note.noteHeight[Std.int(self.par[2])] / 2))))[1], (((etime - 6357.6158940397345)) / 3178.80794702))
    elseif (etime > 4768.2119205298) then
      y2 = 360
    elseif (etime > 3178.8079470198672) then
      y2 = FlxMath.lerp(ylist[Std.int(self.par[2])], 360, (((etime - 3178.8079470198672)) / 1589.40397351))
    end
    local z1 = ((200 / 0.7) + (FlxMath.fastSin((((((stime / 794.701986755) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 50))
    local x1 = (150 + (FlxMath.fastCos((((((stime / 794.701986755) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 270))
    if (stime > 11125.827814569537) then
      z1 = ((200 / 0.7) + (FlxMath.fastSin(((((((stime / 794.701986755) * 2) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 50))
      x1 = (150 + (FlxMath.fastCos(((((((stime / 794.701986755) * 2) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 270))
    end
    local z2 = ((200 / 0.7) + (FlxMath.fastSin((((((etime / 794.701986755) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 50))
    local x2 = (150 + (FlxMath.fastCos((((((etime / 794.701986755) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 270))
    if (etime > 11125.827814569537) then
      z2 = ((200 / 0.7) + (FlxMath.fastSin(((((((etime / 794.701986755) * 2) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 50))
      x2 = (150 + (FlxMath.fastCos(((((((etime / 794.701986755) * 2) - 1) + (Std.int(self.par[2]) * 0.5))) * Math.PI)) * 270))
    end
    local p0 = NoteObject.toScreen(x1, (y - (self.par[3] / 2)), z1)
    local p1 = NoteObject.toScreen(x1, (y + (self.par[3] / 2)), z1)
    if (stime > 9536.423841059603) then
      p0 = NoteObject.toScreen((x1 - (self.par[3] / 2)), y, z1)
      p1 = NoteObject.toScreen((x1 + (self.par[3] / 2)), y, z1)
    end
    local p2 = NoteObject.toScreen(x2, (y2 - (self.par[3] / 2)), z2)
    local p3 = NoteObject.toScreen(x2, (y2 + (self.par[3] / 2)), z2)
    if (etime > 9536.423841059603) then
      p2 = NoteObject.toScreen((x2 - (self.par[3] / 2)), y2, z2)
      p3 = NoteObject.toScreen((x2 + (self.par[3] / 2)), y2, z2)
    end
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 1 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local wx = ((100 + (320 * self.par[2])) + (FlxMath.fastSin(((((stime / 794.701986755) + self.par[2])) * Math.PI)) * 150))
    local z = ((200 / 0.7) + (FlxMath.fastCos(((((stime / 794.701986755) + self.par[2])) * Math.PI)) * 50))
    local wy = ((50 - (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    if FlxG.save.data.downscroll then
      wy = ((670 + (((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
    local wx2 = ((100 + (320 * self.par[2])) + (FlxMath.fastSin(((((etime / 794.701986755) + self.par[2])) * Math.PI)) * 150))
    local z2 = ((200 / 0.7) + (FlxMath.fastCos(((((etime / 794.701986755) + self.par[2])) * Math.PI)) * 50))
    local wy2 = ((50 - (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    if FlxG.save.data.downscroll then
      wy2 = ((670 + (((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
    local w0 = NoteObject.toScreen((wx - (self.par[3] / 2)), wy, z)
    local w1 = NoteObject.toScreen((wx + (self.par[3] / 2)), wy, z)
    local w2 = NoteObject.toScreen((wx2 - (self.par[3] / 2)), wy2, z2)
    local w3 = NoteObject.toScreen((wx2 + (self.par[3] / 2)), wy2, z2)
    return H.arr({[0]=H.arr({[0]=w0[0], w0[1], w1[0], w1[1], w2[0], w2[1], w3[0], w3[1]}, 8), uvt}, 2)
  elseif sw1 == 2 then
    local st = (((Conductor.songPosition - 65165.56291390731)) / 397.350993377)
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local mst1 = (((stime - 65165.56291390731)) / 397.350993377)
    local x1 = (640 + (300 * FlxMath.fastCos(((stime / 794.701986755) * Math.PI))))
    local y1 = (360 + (200 * FlxMath.fastSin(((stime / 794.701986755) * Math.PI))))
    local group1 = Math.floor((Math.floor((mst1 / 2)) - (st / 2)))
    group1 = group1 + (H.mod(((mst1 / 2)), 1))
    local mst2 = (((etime - 65165.56291390731)) / 397.350993377)
    local x2 = (640 + (300 * FlxMath.fastCos(((etime / 794.701986755) * Math.PI))))
    local y2 = (360 + (200 * FlxMath.fastSin(((etime / 794.701986755) * Math.PI))))
    local group2 = Math.floor((Math.floor((mst2 / 2)) - (st / 2)))
    group2 = group2 + (H.mod(((mst2 / 2)), 1))
    if (mst1 >= 32) then
      x1 = (190 + (300 * self.par[3]))
      y1 = (360 + (400 * FlxMath.fastSin(((stime / 794.701986755) * Math.PI))))
      x2 = (190 + (300 * self.par[3]))
      y2 = (360 + (400 * FlxMath.fastSin(((etime / 794.701986755) * Math.PI))))
    end
    local z1, z2
    if (((((((st > 12) and (st < 16))) or (((st > 28) and (st < 32)))) or (((st > 40) and (st < 48)))) or (((st > 56) and (st < 64)))) or (st < 0)) then
      z1 = (200 + ((1050 * ((mst1 - st))) / 2))
      z2 = (200 + ((1050 * ((mst2 - st))) / 2))
    elseif (H.mod(st, 2) > 1.5) then
      z1 = (((200 + (1050 * group1)) + 50) + (2000 * ((2 - H.mod(st, 2)))))
      z2 = (((200 + (1050 * group2)) + 50) + (2000 * ((2 - H.mod(st, 2)))))
    else
      group1 = group1 + (1)
      z1 = ((200 + (1050 * group1)) + ((50 * ((1.5 - H.mod(st, 2)))) / 1.5))
      group2 = group2 + (1)
      z2 = ((200 + (1050 * group2)) + ((50 * ((1.5 - H.mod(st, 2)))) / 1.5))
    end
    local p0 = NoteObject.toScreen(x1, (y1 - (self.par[2] / 2)), z1)
    local p1 = NoteObject.toScreen(x1, (y1 + (self.par[2] / 2)), z1)
    local p2 = NoteObject.toScreen(x2, (y2 - (self.par[2] / 2)), z2)
    local p3 = NoteObject.toScreen(x2, (y2 + (self.par[2] / 2)), z2)
    if (z1 < 0) then
      return H.arr({[0]=H.arr({[0]=0, 0, 0, 0, 0, 0, 0, 0}, 8), uvt}, 2)
    end
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 3 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local z1 = 300
    local z2 = 300
    if (stime > 103311.25827814577) then
      if (Conductor.songPosition > (stime - (self.par[4] * Conductor.stepCrochet))) then
        local abb = ((((Conductor.songPosition - stime) + (self.par[4] * Conductor.stepCrochet))) / Conductor.stepCrochet)
        if (abb > (self.par[4] + head)) then
          z1 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(Conductor.songPosition, 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
        else
          z1 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(((Conductor.songPosition - ((((self.par[4] + head) - abb)) * 100))), 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
        end
        if (abb > (self.par[4] + tail)) then
          z2 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(Conductor.songPosition, 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
        else
          z2 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(((Conductor.songPosition - ((((self.par[4] + tail) - abb)) * 100))), 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
        end
      else
        z1 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(((Conductor.songPosition - (((self.par[4] + head)) * 100))), 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
        z2 = (300 + (300 * Math.abs(FlxMath.fastSin(((((H.mod(((Conductor.songPosition - (((self.par[4] + tail)) * 100))), 1589.40397351)) / 1589.40397351) * 2) * Math.PI)))))
      end
    end
    local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
    if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
      ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
    end
    if (Conductor.songPosition < 90596.02649006629) then
      ang = 0
    end
    local x01 = ((160 * ((1.5 - self.par[3]))) - (self.par[2] / 2))
    local x02 = ((160 * ((1.5 - self.par[3]))) + (self.par[2] / 2))
    local y01 = (((((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))) * (((self.par[5] == 1) and 1 or (-1))))
    local y02 = (((((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1)))) * (((self.par[5] == 1) and 1 or (-1))))
    local x0 = ((640 - (FlxMath.fastCos(ang) * x01)) - (FlxMath.fastSin(ang) * y01))
    local y0 = ((360 - (FlxMath.fastSin(ang) * x01)) + (FlxMath.fastCos(ang) * y01))
    local x1 = ((640 - (FlxMath.fastCos(ang) * x02)) - (FlxMath.fastSin(ang) * y01))
    local y1 = ((360 - (FlxMath.fastSin(ang) * x02)) + (FlxMath.fastCos(ang) * y01))
    local x2 = ((640 - (FlxMath.fastCos(ang) * x01)) - (FlxMath.fastSin(ang) * y02))
    local y2 = ((360 - (FlxMath.fastSin(ang) * x01)) + (FlxMath.fastCos(ang) * y02))
    local x3 = ((640 - (FlxMath.fastCos(ang) * x02)) - (FlxMath.fastSin(ang) * y02))
    local y3 = ((360 - (FlxMath.fastSin(ang) * x02)) + (FlxMath.fastCos(ang) * y02))
    local p0 = NoteObject.toScreen(x0, y0, z1)
    local p1 = NoteObject.toScreen(x1, y1, z1)
    local p2 = NoteObject.toScreen(x2, y2, z2)
    local p3 = NoteObject.toScreen(x3, y3, z2)
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  elseif sw1 == 4 then
    local stime = FlxMath.lerp(self.par[0], self.par[1], head)
    local etime = FlxMath.lerp(self.par[0], self.par[1], tail)
    local x = NoteObject.toWorld((((self.par[4] == 1)) and 1040 or 240), 360)[0]
    local y1 = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and ((550 + (Note.noteHeight[Std.int(self.par[3])] / 2))) or ((50 + (Note.noteHeight[Std.int(self.par[3])] / 2))))) + ((((Conductor.songPosition - stime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1))))))[1]
    local y2 = NoteObject.toWorld(640, (((FlxG.save.data.downscroll and ((550 + (Note.noteHeight[Std.int(self.par[3])] / 2))) or ((50 + (Note.noteHeight[Std.int(self.par[3])] / 2))))) + ((((Conductor.songPosition - etime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))) * ((FlxG.save.data.downscroll and 1 or (-1))))))[1]
    local ang = ((Math.floor((((Conductor.songPosition - 90596.02649006629)) / 794.701986755)) * Math.PI) / 8)
    if (H.mod(Conductor.songPosition, 794.701986755) > 694.701986755) then
      ang = ang + ((((((H.mod(Conductor.songPosition, 794.701986755)) - 694.701986755)) / 800) * Math.PI))
    end
    if (Conductor.songPosition < 116026.49006622526) then
      ang = 0
    end
    local z = ((200 / 0.7) - (FlxMath.fastSin(ang) * (((self.par[4] == 1) and 100 or (-100)))))
    x = ((640 + (FlxMath.fastCos(ang) * ((x - 640)))) + (160 * ((self.par[3] - 1.5))))
    local p0 = NoteObject.toScreen((x - (self.par[2] / 2)), y1, z)
    local p1 = NoteObject.toScreen((x + (self.par[2] / 2)), y1, z)
    local p2 = NoteObject.toScreen((x - (self.par[2] / 2)), y2, z)
    local p3 = NoteObject.toScreen((x + (self.par[2] / 2)), y2, z)
    return H.arr({[0]=H.arr({[0]=p0[0], p0[1], p1[0], p1[1], p2[0], p2[1], p3[0], p3[1]}, 8), uvt}, 2)
  end
  return nil
end

local M = mDestiny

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
function Obj:loadGraphic(name)
    if self.lastGraphic == name then return end
    self.lastGraphic = name
    if self.tag then
        pcall(loadGraphic, self.tag, name)
        local fw, fh = getProperty(self.tag .. '.frameWidth'), getProperty(self.tag .. '.frameHeight')
        if type(fw) == 'number' and fw > 0 then
            self.frameWidth, self.frameHeight = fw, fh
            self.width, self.height = fw, fh; self.ow, self.oh = fw, fh
        end
    end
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

function onDestroy()
    pcall(runHaxeFunction, 'gxRelease')
end

function galaxySettle()
    if S.disabled then return end
    S.disabled = true
    pcall(restoreAll)
end
