local CFG = {enabled = true, skipOnEasy = true}
local songKey = 'cona'

local H = {}
local AM = {}
AM.__index = function(t, k)
    if type(k) == 'number' then return 0 end
end
function H.arr(t, n) t.n = n; return setmetatable(t, AM) end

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

local Conductor, FlxG, FlxMath, PlayState, Note, PlayMoving, RenderPath, mCona
Conductor = {songPosition = 0, stepCrochet = 100}
FlxG = {width = 1280, height = 720, save = {data = {downscroll = false}}}
local function fastSin(n)
    n = n * 0.3183098862
    if n > 1 then local c = math.ceil(n); n = n - (c - c % 2)
    elseif n < -1 then local c = math.ceil(-n); n = n + (c - c % 2) end
    if n > 0 then return n * (3.1 + n * (0.5 + n * (-7.2 + n * 3.6))) end
    return n * (3.1 - n * (0.5 + n * (7.2 + n * 3.6)))
end
FlxMath = {
    roundDecimal = function(v, p) local m = 1; for count = 1, p do m = m * 10 end; return math.floor(v * m + 0.5) / m end,
    lerp = function(a, b, r) return a + r * (b - a) end,
    fastSin = fastSin,
    fastCos = function(n) return fastSin(n + 1.570796327) end,
}
PlayState = {SONG = {speed = 1, song = ''}}
Note = {}
PlayMoving = {}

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

mCona = H.class(nil)
function mCona.pos(daNote, strumLine)
  if ((daNote.strumTime >= 15000) and (daNote.strumTime < 21562)) then
    if (Conductor.songPosition < 15000) then
      if FlxG.save.data.downscroll then
        daNote.y = (((strumLine.y + (((15000 - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2)))))) + (((Conductor.songPosition - 15000)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      else
        daNote.y = (((strumLine.y - (((15000 - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2)))))) - (((Conductor.songPosition - 15000)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      end
    else
      if FlxG.save.data.downscroll then
        daNote.y = ((strumLine.y + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2))))))
      else
        daNote.y = ((strumLine.y - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2))))))
      end
    end
    if (daNote.isSustainNote and daNote.animation.curAnim.name:endsWith("hold")) then
      daNote.scale.y = (((((0.7 * Conductor.stepCrochet) / 100) * 1.5) * PlayState.SONG.speed) / 1.5)
      daNote:updateHitbox()
    end
  elseif ((daNote.strumTime >= 22500) and (daNote.strumTime < 26016)) then
    if (Conductor.songPosition < 22500) then
      if FlxG.save.data.downscroll then
        daNote.y = (((strumLine.y + (((22500 - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2)))))) + (((Conductor.songPosition - 22500)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      else
        daNote.y = (((strumLine.y - (((22500 - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2)))))) - (((Conductor.songPosition - 22500)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2)))))
      end
    else
      if FlxG.save.data.downscroll then
        daNote.y = ((strumLine.y + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2))))))
      else
        daNote.y = ((strumLine.y - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal((PlayState.SONG.speed / 1.5), 2))))))
      end
    end
    if (daNote.isSustainNote and daNote.animation.curAnim.name:endsWith("hold")) then
      daNote.scale.y = (((((0.7 * Conductor.stepCrochet) / 100) * 1.5) * PlayState.SONG.speed) / 1.5)
      daNote:updateHitbox()
    end
  elseif ((((daNote.strumTime >= 45000) and (daNote.strumTime < 59766))) or ((((daNote.strumTime >= 45000) and (daNote.strumTime < 65625.0)) and daNote.mustPress))) then
    if FlxG.save.data.downscroll then
      daNote.y = ((PlayMoving.ylist[daNote.noteData] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    else
      daNote.y = ((PlayMoving.ylist[daNote.noteData] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
  elseif ((daNote.strumTime >= 60000) and (daNote.strumTime < 74766)) then
    if (not daNote.mustPress) then
      local sw1 = daNote.noteData
      if sw1 == 0 then
        daNote.x = ((218 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        daNote.y = 300
        if (daNote.x > 500) then
          daNote.alpha = (((550 - daNote.x)) / 50)
        else
          daNote.alpha = 1
        end
      elseif sw1 == 1 then
        daNote.x = 218
        daNote.y = ((300 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      elseif sw1 == 2 then
        daNote.x = 218
        daNote.y = ((300 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      elseif sw1 == 3 then
        daNote.x = ((218 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        daNote.y = 300
        if (daNote.x > 500) then
          daNote.alpha = (((550 - daNote.x)) / 50)
        else
          daNote.alpha = 1
        end
      end
    else
      local sw2 = daNote.noteData
      if sw2 == 0 then
        daNote.x = ((858 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        daNote.y = 300
        if (daNote.x < 570) then
          daNote.alpha = (((daNote.x - 520)) / 50)
        else
          daNote.alpha = 1
        end
      elseif sw2 == 1 then
        daNote.x = 858
        daNote.y = ((300 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      elseif sw2 == 2 then
        daNote.x = 858
        daNote.y = ((300 + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      elseif sw2 == 3 then
        daNote.x = ((858 - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        daNote.y = 300
        if (daNote.x < 570) then
          daNote.alpha = (((daNote.x - 520)) / 50)
        else
          daNote.alpha = 1
        end
      end
    end
  elseif ((daNote.strumTime >= 90000) and (daNote.strumTime < 120000)) then
    if FlxG.save.data.downscroll then
      if ((((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 0) and daNote.mustPress)) or ((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 1) and (not daNote.mustPress))) then
        if daNote.mustPress then
          daNote.y = ((PlayMoving.ylist[0] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        else
          daNote.y = ((PlayMoving.ylist[1] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        end
      else
        if daNote.mustPress then
          daNote.y = ((PlayMoving.ylist[0] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        else
          daNote.y = ((PlayMoving.ylist[1] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        end
      end
    else
      if ((((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 0) and daNote.mustPress)) or ((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 1) and (not daNote.mustPress))) then
        if daNote.mustPress then
          daNote.y = ((PlayMoving.ylist[0] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        else
          daNote.y = ((PlayMoving.ylist[1] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        end
      else
        if daNote.mustPress then
          daNote.y = ((PlayMoving.ylist[0] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        else
          daNote.y = ((PlayMoving.ylist[1] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
        end
      end
    end
  elseif (daNote.strumTime >= 120000) then
    if daNote.mustPress then
      daNote.x = PlayMoving.pxlist[daNote.noteData]
      if FlxG.save.data.downscroll then
        daNote.y = ((PlayMoving.ylist[0] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      else
        daNote.y = ((PlayMoving.ylist[0] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      end
      if daNote.isSustainNote then
        daNote.x = daNote.x + (daNote.width)
      end
    else
      daNote.x = PlayMoving.xlist[daNote.noteData]
      if FlxG.save.data.downscroll then
        daNote.y = ((PlayMoving.ylist[1] - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      else
        daNote.y = ((PlayMoving.ylist[1] + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
      end
      if daNote.isSustainNote then
        daNote.x = daNote.x + (daNote.width)
      end
    end
  else
    if FlxG.save.data.downscroll then
      daNote.y = ((strumLine.y + (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    else
      daNote.y = ((strumLine.y - (((Conductor.songPosition - daNote.strumTime)) * ((0.45 * FlxMath.roundDecimal(PlayState.SONG.speed, 2))))))
    end
  end
end
function mCona.spos(dastrum, strumLine)
  if ((Conductor.songPosition >= 30000) and (Conductor.songPosition < 45000)) then
    if FlxG.save.data.downscroll then
      if (H.mod(Std.int((((Conductor.songPosition - 30000)) / 937.5)), 2) == 0) then
        dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
      else
        dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
      end
    else
      if (H.mod(Std.int((((Conductor.songPosition - 30000)) / 937.5)), 2) == 0) then
        dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
      else
        dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
      end
    end
    strumLine.y = dastrum.y
  elseif ((Conductor.songPosition >= 45000) and (Conductor.songPosition < 59531.25)) then
    local sw3 = H.mod(Std.int((((Conductor.songPosition - 30000)) / 937.5)), 4)
    if sw3 == 0 then
      if (H.mod(dastrum.ID, 2) == 0) then
        if FlxG.save.data.downscroll then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        end
      end
    elseif sw3 == 1 then
      if (H.mod(dastrum.ID, 2) == 0) then
        if FlxG.save.data.downscroll then
          dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        end
      end
    elseif sw3 == 2 then
      if (H.mod(dastrum.ID, 2) == 1) then
        if FlxG.save.data.downscroll then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        end
      end
    elseif sw3 == 3 then
      if (H.mod(dastrum.ID, 2) == 1) then
        if FlxG.save.data.downscroll then
          dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
        end
      end
    end
    PlayMoving.ylist[dastrum.ID] = dastrum.y
  elseif ((Conductor.songPosition >= 59531.25) and (Conductor.songPosition < 73125)) then
    if (Conductor.songPosition < 60000.0) then
      if (dastrum.x > 640) then
        if (H.mod(dastrum.ID, 2) == 1) then
          if FlxG.save.data.downscroll then
            dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
          else
            dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 30000)), 937.5)) / 937.5) * 200))
          end
        end
        PlayMoving.ylist[dastrum.ID] = dastrum.y
      else
        dastrum.x = (PlayMoving.oxlist[dastrum.ID] - ((((Conductor.songPosition - 59531.25)) / 468.75) * ((PlayMoving.oxlist[dastrum.ID] - 218))))
        if FlxG.save.data.downscroll then
          dastrum.y = (550 - ((((Conductor.songPosition - 59531.25)) / 468.75) * 250))
        else
          dastrum.y = (50 + ((((Conductor.songPosition - 59531.25)) / 468.75) * 250))
        end
      end
    elseif ((Conductor.songPosition >= 63750.0) and (Conductor.songPosition < 64218.75)) then
      if (dastrum.x > 640) then
        dastrum.x = (PlayMoving.poxlist[dastrum.ID] - ((((Conductor.songPosition - 63750.0)) / 468.75) * ((PlayMoving.poxlist[dastrum.ID] - 858))))
        if FlxG.save.data.downscroll then
          dastrum.y = (550 - ((((Conductor.songPosition - 63750.0)) / 468.75) * 250))
        else
          dastrum.y = (50 + ((((Conductor.songPosition - 63750.0)) / 468.75) * 250))
        end
      end
    end
  elseif ((Conductor.songPosition >= 74531.25) and (Conductor.songPosition < 75468.75)) then
    if (Conductor.songPosition < 75000.0) then
      if (dastrum.x < 640) then
        dastrum.x = (218 - ((((Conductor.songPosition - 74531.25)) / 468.75) * ((218 - PlayMoving.oxlist[dastrum.ID]))))
        if FlxG.save.data.downscroll then
          dastrum.y = (300 + ((((Conductor.songPosition - 74531.25)) / 468.75) * 250))
        else
          dastrum.y = (300 - ((((Conductor.songPosition - 74531.25)) / 468.75) * 250))
        end
      end
    elseif ((Conductor.songPosition >= 75000.0) and (Conductor.songPosition < 75468.75)) then
      if (dastrum.x > 640) then
        dastrum.x = (858 + ((((Conductor.songPosition - 75000.0)) / 468.75) * ((PlayMoving.poxlist[dastrum.ID] - 858))))
        if FlxG.save.data.downscroll then
          dastrum.y = (300 + ((((Conductor.songPosition - 75000.0)) / 468.75) * 250))
        else
          dastrum.y = (300 - ((((Conductor.songPosition - 75000.0)) / 468.75) * 250))
        end
      end
    end
  elseif ((Conductor.songPosition >= 89531.25) and (Conductor.songPosition < 90000)) then
    if (dastrum.x < 640) then
      if FlxG.save.data.downscroll then
        dastrum.y = (550 - ((((Conductor.songPosition - 89531.25)) / 468.75) * 500))
      else
        dastrum.y = (50 + ((((Conductor.songPosition - 89531.25)) / 468.75) * 500))
      end
    end
  elseif ((Conductor.songPosition >= 90000) and (Conductor.songPosition < 120000)) then
    if FlxG.save.data.downscroll then
      if ((((H.mod(Std.int((((Conductor.songPosition - 90000)) / 7500)), 2) == 0) and (dastrum.x > 640))) or ((H.mod(Std.int((((Conductor.songPosition - 90000)) / 7500)), 2) == 1) and (dastrum.x < 640))) then
        if (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 8) > 5) then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 90000)), 1875)) / 1875) * 500))
        elseif (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 2) == 0) then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        end
      else
        if (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 8) > 5) then
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 90000)), 1875)) / 1875) * 500))
        elseif (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 2) == 0) then
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        end
      end
    else
      if ((((H.mod(Std.int((((Conductor.songPosition - 90000)) / 7500)), 2) == 0) and (dastrum.x > 640))) or ((H.mod(Std.int((((Conductor.songPosition - 90000)) / 7500)), 2) == 1) and (dastrum.x < 640))) then
        if (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 8) > 5) then
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 90000)), 1875)) / 1875) * 500))
        elseif (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 2) == 0) then
          dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (250 - (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        end
      else
        if (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 8) > 5) then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 90000)), 1875)) / 1875) * 500))
        elseif (H.mod(Std.int((((Conductor.songPosition - 90000)) / 937.5)), 2) == 0) then
          dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        else
          dastrum.y = (350 + (((H.mod(((Conductor.songPosition - 90000)), 937.5)) / 937.5) * 200))
        end
      end
    end
    if (dastrum.x < 640) then
      PlayMoving.ylist[1] = dastrum.y
    else
      PlayMoving.ylist[0] = dastrum.y
    end
  elseif ((Conductor.songPosition >= 120000) and (Conductor.songPosition < 120937.5)) then
    if (dastrum.x > (472 + (dastrum.ID * 112))) then
      dastrum.x = (PlayMoving.poxlist[dastrum.ID] + (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * (((472 + (dastrum.ID * 112)) - PlayMoving.poxlist[dastrum.ID]))))
      if FlxG.save.data.downscroll then
        dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * 250))
      else
        dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * 250))
      end
      PlayMoving.ylist[0] = dastrum.y
      PlayMoving.pxlist[dastrum.ID] = dastrum.x
    else
      dastrum.x = (PlayMoving.oxlist[dastrum.ID] + (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * (((472 + (dastrum.ID * 112)) - PlayMoving.oxlist[dastrum.ID]))))
      if FlxG.save.data.downscroll then
        dastrum.y = (50 + (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * 250))
      else
        dastrum.y = (550 - (((H.mod(((Conductor.songPosition - 120000)), 937.5)) / 937.5) * 250))
      end
      PlayMoving.ylist[1] = dastrum.y
      PlayMoving.xlist[dastrum.ID] = dastrum.x
    end
  elseif (Conductor.songPosition >= 120937.5) then
    dastrum.x = (472 + (dastrum.ID * 112))
    dastrum.y = 300
    PlayMoving.ylist[0] = dastrum.y
    PlayMoving.pxlist[dastrum.ID] = dastrum.x
    PlayMoving.ylist[1] = dastrum.y
    PlayMoving.xlist[dastrum.ID] = dastrum.x
  end
end
function mCona.ups(daNote, strumLine)
  if ((daNote.strumTime >= 90000) and (daNote.strumTime < 120000)) then
    if FlxG.save.data.downscroll then
      if ((((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 0) and daNote.mustPress)) or ((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 1) and (not daNote.mustPress))) then
        daNote.angle = 180
        return 1
      else
        daNote.angle = 0
        return 2
      end
    else
      if ((((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 0) and daNote.mustPress)) or ((H.mod(Std.int((((daNote.strumTime - 90000)) / 7500)), 2) == 1) and (not daNote.mustPress))) then
        daNote.angle = 0
        return 2
      else
        daNote.angle = 180
        return 1
      end
    end
  elseif (daNote.strumTime > 120000) then
    if FlxG.save.data.downscroll then
      if daNote.mustPress then
        daNote.angle = 180
        return 1
      else
        daNote.angle = 0
        return 2
      end
    else
      if daNote.mustPress then
        daNote.angle = 0
        return 2
      else
        daNote.angle = 180
        return 1
      end
    end
  else
    if FlxG.save.data.downscroll then
      daNote.angle = 180
      return 1
    else
      daNote.angle = 0
      return 2
    end
  end
end
function mCona.stry(daNote, strumLine)
  if ((((daNote.strumTime >= 45000) and (daNote.strumTime < 59766))) or ((((daNote.strumTime >= 45000) and (daNote.strumTime < 65625.0)) and daNote.mustPress))) then
    return PlayMoving.ylist[daNote.noteData]
  elseif (daNote.strumTime >= 90000) then
    if daNote.mustPress then
      return PlayMoving.ylist[0]
    else
      return PlayMoving.ylist[1]
    end
  else
    return strumLine.y
  end
end

local M = mCona
local headW = 109
local headS = 109 / 157
local headH = 154 * headS
local laneFrame = {[0] = {154, 157}, [1] = {157, 154}, [2] = {157, 154}, [3] = {154, 157}}
local holdF, endF = {50, 44}, {50, 64}
local susOff = (headW - 50 * headS) / 2

Note.swagWidth = 160 * 0.7
Note.noteWidth = H.arr({[0] = headW, headW, headW, headW}, 4)
Note.noteHeight = H.arr({[0] = headH, headH, headH, headH}, 4)

local function resetMoving(down)
    local y0 = 50
    if down then y0 = 550 end
    PlayMoving.sy = y0
    PlayMoving.xlist = H.arr({[0] = 50, 162, 274, 386}, 4)
    PlayMoving.oxlist = H.arr({[0] = 50, 162, 274, 386}, 4)
    PlayMoving.pxlist = H.arr({[0] = 690, 802, 914, 1026}, 4)
    PlayMoving.poxlist = H.arr({[0] = 690, 802, 914, 1026}, 4)
    PlayMoving.nlist = H.arr({[0] = 50, 162, 274, 386}, 4)
    PlayMoving.pnlist = H.arr({[0] = 690, 802, 914, 1026}, 4)
    PlayMoving.ylist = H.arr({[0] = y0, y0, y0, y0}, 4)
    PlayMoving.pylist = H.arr({[0] = y0, y0, y0, y0}, 4)
end

local NP = {}
NP.__index = NP
local function newPt(x, y) return {x = x or 0, y = y or 0, set = function(self, a, b) self.x = a or 0; self.y = b or 0; return self end} end

function NP:updateHitbox()
    self.width = math.abs(self.scale.x) * self.frameWidth
    self.height = math.abs(self.scale.y) * self.frameHeight
    self.offset.x = -0.5 * (self.width - self.frameWidth)
    self.offset.y = -0.5 * (self.height - self.frameHeight)
    self.hitboxDirty = true
end

local B = {P = {}, nextId = 0, strums = {}, strumLine = {x = 0, y = 50}, lastClip = {}, seen = {}}

local function newNoteProxy(t, lane, must, sus, isEnd, speed, step)
    local p = setmetatable({
        strumTime = t, noteData = lane, mustPress = must, isSustainNote = sus,
        x = 50 + 112 * lane + (must and 640 or 0) + (sus and susOff or 0), y = -2000,
        angle = 0, alpha = sus and 0.6 or 1, visible = true, active = true,
        scale = newPt(headS, headS), offset = newPt(0, 0),
        wasGoodHit = false, canBeHit = false,
        rendermode = 0, renderer = nil, clipRect = nil,
        animation = {curAnim = {name = ''}},
    }, NP)
    local c = ({'purple', 'blue', 'green', 'red'})[lane + 1]
    if not sus then
        p.frameWidth, p.frameHeight = 157, 154
        p:updateHitbox()
        p.frameWidth, p.frameHeight = laneFrame[lane][1], laneFrame[lane][2]
        p.animation.curAnim.name = c .. 'Scroll'
    elseif isEnd then
        p.frameWidth, p.frameHeight = endF[1], endF[2]
        p.animation.curAnim.name = c .. 'holdend'
        p:updateHitbox()
    else
        p.frameWidth, p.frameHeight = holdF[1], holdF[2]
        p.animation.curAnim.name = c .. 'hold'
        p.scale.y = headS * step / 100 * 1.5 * speed
        p:updateHitbox()
    end
    p.hitboxDirty = sus
    p.scaleSent = nil
    return p
end

local function noteLane(v, fallback)
    if type(v) ~= 'number' then v = fallback or 0 end
    return math.floor(v) % 4
end
local function setLane(p, lane, must)
    local sus = p.isSustainNote
    p.noteData, p.mustPress = lane, must
    p.x = 50 + 112 * lane + (must and 640 or 0) + (sus and susOff or 0)
    local c = ({'purple', 'blue', 'green', 'red'})[lane + 1]
    if not sus then
        p.frameWidth, p.frameHeight = laneFrame[lane][1], laneFrame[lane][2]
        p.animation.curAnim.name = c .. 'Scroll'
    elseif string.sub(p.animation.curAnim.name, -3) == 'end' then
        p.animation.curAnim.name = c .. 'holdend'
    else
        p.animation.curAnim.name = c .. 'hold'
    end
end
local function showHidden(p)
    if Conductor.songPosition > p.strumTime then return false end
    if M.show ~= nil then return M.show(p) end
    if FlxG.save.data.downscroll then return p.y < -p.height end
    return p.y > FlxG.height
end

local function shape(p)
    local SL = B.strumLine
    if p.isSustainNote and p.rendermode == 0 then
        if M.ups(p, SL) == 1 and string.sub(p.animation.curAnim.name, -3) == 'end' then p.y = p.y + p.height end
        p.clipRect = nil
    end
    if not p.isSustainNote then return end
    local sw = Note.swagWidth / 2
    local cross = (M.ups(p, SL) == 1 and p.y - p.offset.y * p.scale.y + p.height >= M.stry(p, SL) + sw)
        or (M.ups(p, SL) == 2 and p.y + p.offset.y <= M.stry(p, SL) + sw)
        or (M.ups(p, SL) == 0 and p.x + p.offset.x <= M.stry(p, SL) + sw)
        or (M.ups(p, SL) == 3 and p.x - p.offset.x * p.scale.y + p.height >= M.stry(p, SL) + sw)
    if not cross then return end
    local held = (not p.mustPress) or p.wasGoodHit or (p.prevNote ~= nil and p.prevNote.wasGoodHit and not p.canBeHit)
    if not held then return end
    local r = {x = 0, y = M.stry(p, SL) + sw - p.y, w = p.width * 2, h = p.height * 2}
    local u = M.ups(p, SL)
    if u == 0 then
        r.y = M.stry(p, SL) + sw - p.x; r.x = r.x / p.scale.y; r.h = r.h - r.y
    elseif u == 1 then
        r.h = (M.stry(p, SL) + sw - p.y) / p.scale.y; r.y = p.frameHeight - r.h
    elseif u == 2 then
        r.y = r.y / p.scale.y; r.h = r.h - r.y
    elseif u == 3 then
        r.h = (M.stry(p, SL) + sw - p.x) / p.scale.y; r.y = p.frameWidth - r.h
    end
    p.clipRect = r
end

local function finite(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge end

local function pathGeom(p)
    local R = p.renderer
    if R == nil or R.mode ~= 1 then return nil end
    local par = R.par
    if not finite(R.bili) then return nil end
    for k = 0, 6 do
        if not finite(par[k]) then return nil end
    end
    local r = 1 - R.bili
    local s0, e0 = nil, nil
    local steps = 0
    while r + 0.1 < 1 and steps < 64 do
        steps = steps + 1
        local a, b = r, r + 0.1
        local sd = FlxMath.lerp(par[0], par[1], a)
        local ed = FlxMath.lerp(par[0], par[1], b)
        local ok = true
        if par[6] > 0 and sd > par[6] then ok = false end
        if ok and par[6] > 0 and ed > par[6] then ed = par[6] end
        if ok then
            if s0 == nil then s0 = sd end
            e0 = ed
        end
        r = b
    end
    if s0 == nil or e0 == nil or e0 == s0 then return nil end
    local ang = par[5] / 180 * Math.PI
    local sn, cs = FlxMath.fastSin(ang), FlxMath.fastCos(ang)
    local mid = (s0 + e0) / 2
    return par[2] - sn * mid, par[3] + cs * mid, math.abs(e0 - s0), par[4], par[5]
end

local HX2D = [[
import flixel.math.FlxRect;
function gxClip(a) {
    var i = 0;
    while (i + 4 < a.length) {
        var n = game.notes.members[Std.int(a[i])];
        if (n != null) {
            if (a[i + 3] < 0) n.clipRect = null;
            else n.clipRect = new FlxRect(a[i + 1], a[i + 2], a[i + 3], a[i + 4]);
        }
        i += 5;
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
        if (o.canBeHit) f += 4;
        out.push(o.ID);
        out.push(f);
    }
    return out;
}

function gxNoteInfo(idx) {
    var out = [];
    var m = game.notes.members;
    for (k in idx) {
        var o = m[Std.int(k)];
        if (o == null) {
            for (f in 0...4) out.push(null);
            continue;
        }
        var v = o.prevNote;
        var a = o.animation.curAnim;
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(a == null ? '' : a.name);
        out.push(v == null ? null : v.ID);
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
            else if (c == 6) o.visible = v;
            else if (c == 7) o.offset.x = v;
            else if (c == 8) o.offset.y = v;
            else if (c == 9) o.updateHitbox();
            else if (c == 11) o.ID = Std.int(v);
            else if (c == 12) o.copyX = v;
            else if (c == 13) o.copyY = v;
            else if (c == 14) o.copyAngle = v;
            else if (c == 15) o.copyAlpha = v;
            else if (c == 16) o.flipY = v;
        }
        k += 4;
    }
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
}

function gxSplashReset() {
    for (sp in game.grpNoteSplashes.members) {
        if (sp != null && sp.config != null) sp.scale.set(sp.config.scale, sp.config.scale);
    }
    return true;
}
]]

local HXOK = false
local splashUntil = -1
local NS = nil
local PUT, putN = {}, 0
local PUTF = {[0] = 'x', [1] = 'y', [2] = 'angle', [3] = 'alpha', [4] = 'scale.x', [5] = 'scale.y', [6] = 'visible',
    [7] = 'offset.x', [8] = 'offset.y', [11] = 'ID', [12] = 'copyX', [13] = 'copyY', [14] = 'copyAngle',
    [15] = 'copyAlpha', [16] = 'flipY', [19] = 'gdevVirtualWidth', [20] = 'gdevVirtualHeight',
    [21] = 'gdevReferenceWidth', [22] = 'gdevReferenceHeight', [23] = 'gdevProjectedWidth', [24] = 'gdevProjectedHeight'}
local PUTG = {[0] = 'notes', 'strumLineNotes'}
local FLAG = {wasGoodHit = 1, canBeHit = 4}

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
    elseif c == 9 then
        updateHitboxFromGroup(PUTG[g], i)
    else
        setPropertyFromGroup(PUTG[g], i, PUTF[c], v)
    end
end

local function qflush()
    if putN == 0 then return end
    runHaxeFunction('gxNotePut', {PUT})
    PUT, putN = {}, 0
end

local INFO = {noteData = 1, mustPress = 2, ['animation.curAnim.name'] = 3, ['prevNote.ID'] = 4}
local INFOBOOL = {mustPress = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 4} end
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

function B.registerNote(i, t, argLane, sus)
    B.nextId = B.nextId + 1
    local id = 900000 + B.nextId
    local get = noteReader(i)
    qset(0, i, 11, id)
    local lane = noteLane(get('noteData'), argLane)
    local must = get('mustPress') == true
    local anim = get('animation.curAnim.name') or ''
    local isEnd = sus and string.sub(anim, -3) == 'end'
    local p = newNoteProxy(t, lane, must, sus, isEnd, PlayState.SONG.speed, Conductor.stepCrochet)
    local pid = get('prevNote.ID')
    if pid ~= nil then p.prevNote = B.P[pid] end
    if p.prevNote == nil then p.prevNote = p end
    p.checked = false
    B.P[id] = p
    for code = 12, 15 do qset(0, i, code, false) end
    if sus then qset(0, i, 16, false) end
end

function B.initStrums()
    local down = FlxG.save.data.downscroll
    B.home = {}
    for k = 0, 7 do
        qset(1, k, 21, headW); qset(1, k, 22, headH)
        B.home[k] = {x = getPropertyFromGroup('strumLineNotes', k, 'x'), y = getPropertyFromGroup('strumLineNotes', k, 'y'),
                     alpha = getPropertyFromGroup('strumLineNotes', k, 'alpha')}
        local lane, player = k % 4, (k >= 4) and 1 or 0
        B.strums[k] = {ID = lane, player = player, x = 50 + 112 * lane + 640 * player, y = PlayMoving.sy,
                       alpha = 1, scale = newPt(headS, headS)}
        B.strums[k].sent = {alpha = 1}
        setPropertyFromGroup('strumLineNotes', k, 'sustainReduce', false)
    end
    B.strumLine.y = PlayMoving.sy
    if down then B.strumLine.y = 550 end
end

local function applyStrum(k)
    local s = B.strums[k]
    local sent = s.sent
    if sent.x ~= s.x then qset(1, k, 0, s.x); sent.x = s.x end
    if sent.y ~= s.y then qset(1, k, 1, s.y); sent.y = s.y end
    if sent.alpha ~= s.alpha then qset(1, k, 3, s.alpha); sent.alpha = s.alpha end
    if sent.sx ~= s.scale.x or sent.sy ~= s.scale.y then
        qset(1, k, 4, s.scale.x / headS)
        qset(1, k, 5, s.scale.y / headS)
        sent.sx, sent.sy = s.scale.x, s.scale.y
    end
end

local newStrumBeats = {}
if songKey == 'underworld' then newStrumBeats = {[96] = true, [160] = true, [256] = true, [384] = true} end

local function newStrums()
    for k = 0, 7 do
        local s = B.strums[k]
        local lane, player = k % 4, (k >= 4) and 1 or 0
        s.x = 50 + 112 * lane + 640 * player
        s.y = B.strumLine.y
        s.alpha = 1
        s.scale.x, s.scale.y = headS, headS
    end
end

local function strumsExist()
    return (getProperty('strumLineNotes.length') or 0) >= 8
end

local function sendGeometry(i, p, w, h)
    if p.gdevW ~= w then qset(0, i, 19, w); p.gdevW = w end
    if p.gdevH ~= h then qset(0, i, 20, h); p.gdevH = h end
end

local function frameNote(i, id, p, clips)
    if not p.checked then
        p.checked = true
        local lane = noteLane(getPropertyFromGroup('notes', i, 'noteData'), p.noteData)
        local must = getPropertyFromGroup('notes', i, 'mustPress') == true
        if lane ~= p.noteData or must ~= p.mustPress then setLane(p, lane, must) end
    end
    p.wasGoodHit = p.wasGoodHit or noteFlag(i, 'wasGoodHit')
    if p.isSustainNote then p.canBeHit = noteFlag(i, 'canBeHit') end
    local hidden = showHidden(p)
    p.visible, p.active = not hidden, not hidden
    M.pos(p, B.strumLine)
    shape(p)
    if p.rendermode ~= 2 then sendGeometry(i, p, p.width, p.height) end
    if p.rendermode == 2 then
        local cx, cy, len, wid, ang = nil, nil, nil, nil, nil
        if p.alpha > 0 and p.visible and p.active then cx, cy, len, wid, ang = pathGeom(p) end
        local drawn = (p.renderer ~= nil and p.alpha > 0 and p.visible and p.active)
        if cx ~= nil and not (finite(cx) and finite(cy) and finite(len) and finite(wid) and finite(ang)) then cx = nil end
        if cx ~= nil then
            local fw, fh = p.frameWidth, p.frameHeight
            sendGeometry(i, p, fw, fh)
            qset(0, i, 7, 0)
            qset(0, i, 8, 0)
            qset(0, i, 23, wid)
            qset(0, i, 24, len)
            qset(0, i, 2, ang)
            qset(0, i, 0, cx - fw / 2)
            qset(0, i, 1, cy - fh / 2)
            qset(0, i, 3, p.alpha)
            qset(0, i, 6, true)
            p.scaleSent = nil
            p.sent = nil
        else
            qset(0, i, 6, false)
            p.sent = nil
        end
        if drawn then
            p.scale.x, p.scale.y = 1, 1
            p:updateHitbox()
            p.hitboxDirty = false
        end
        if B.lastClip[id] ~= nil then clips[#clips + 1] = {i, -1}; B.lastClip[id] = nil end
    else
        if (p.scaleSent == nil or p.scaleSent[1] ~= p.scale.x or p.scaleSent[2] ~= p.scale.y) and finite(p.scale.x) and finite(p.scale.y) then
            qset(0, i, 4, p.scale.x / headS)
            qset(0, i, 5, ((not p.isSustainNote or string.sub(p.animation.curAnim.name, -3) == 'end') and p.scale.y / headS or p.scale.y))
            p.scaleSent = {p.scale.x, p.scale.y}
            p.hitboxDirty = p.hitboxDirty or p.isSustainNote
        end
        if p.hitboxDirty then qset(0, i, 9, 0); p.hitboxDirty = false end
        local sent = p.sent
        if sent == nil then sent = {}; p.sent = sent end
        if p.visible or sent.visible ~= false then
            if sent.x ~= p.x and finite(p.x) then qset(0, i, 0, p.x); sent.x = p.x end
            if sent.y ~= p.y and finite(p.y) then qset(0, i, 1, p.y); sent.y = p.y end
            if sent.angle ~= p.angle and finite(p.angle) then qset(0, i, 2, p.angle); sent.angle = p.angle end
            if sent.alpha ~= p.alpha and finite(p.alpha) then qset(0, i, 3, p.alpha); sent.alpha = p.alpha end
        end
        if sent.visible ~= p.visible then qset(0, i, 6, p.visible); sent.visible = p.visible end
        local c = p.clipRect
        local last = B.lastClip[id]
        if c == nil then
            if last ~= nil then clips[#clips + 1] = {i, -1}; B.lastClip[id] = nil end
        elseif last == nil or last.x ~= c.x or last.y ~= c.y or last.w ~= c.w or last.h ~= c.h then
            clips[#clips + 1] = {i, c.x, c.y, c.w, c.h}
            B.lastClip[id] = {x = c.x, y = c.y, w = c.w, h = c.h}
        end
    end
end

function B.frame()
    if not B.strumsReady and strumsExist() then
        B.initStrums()
        B.strumsReady = true
    end
    readState()
    PUT, putN = {}, 0
    local clips = {}
    local seen = {}
    for i = 0, noteCount() - 1 do
        local id = noteId(i)
        local p = B.P[id]
        if p ~= nil then
            seen[id] = true
            pcall(frameNote, i, id, p, clips)
        end
    end
    if #clips > 0 and HXOK then
        local flat = {}
        for index, c in ipairs(clips) do
            flat[#flat + 1] = c[1]
            if c[2] == -1 then
                flat[#flat + 1] = 0; flat[#flat + 1] = 0; flat[#flat + 1] = -1; flat[#flat + 1] = -1
            else
                flat[#flat + 1] = c[2]; flat[#flat + 1] = c[3]; flat[#flat + 1] = c[4]; flat[#flat + 1] = c[5]
            end
        end
        runHaxeFunction('gxClip', {flat})
    end
    for k = 0, 7 do M.spos(B.strums[k], B.strumLine) end
    if M.pspos ~= nil then for k = 4, 7 do M.pspos(B.strums[k], B.strumLine) end end
    local beat = curBeat or 0
    if B.lastBeat == nil then B.lastBeat = beat end
    for b = B.lastBeat + 1, beat do
        if newStrumBeats[b] then newStrums() end
    end
    B.lastBeat = beat
    if B.strumsReady then for k = 0, 7 do applyStrum(k) end end
    qflush()
    for id in pairs(B.P) do
        if not seen[id] then
            B.seen[id] = (B.seen[id] or 0) + 1
            if B.seen[id] > 2 then B.P[id] = nil; B.seen[id] = nil; B.lastClip[id] = nil end
        else
            B.seen[id] = nil
        end
    end
end

local ON = false
local FAILED = false

local function release()
    local function set(g, i, f, v) pcall(setPropertyFromGroup, g, i, f, v) end
    local okN, n = pcall(getProperty, 'notes.length')
    if not okN or type(n) ~= 'number' then n = 0 end
    local flat = {}
    local speed = 1
    pcall(function() speed = getProperty('songSpeed') or 1 end)
    for i = 0, n - 1 do
        local ok, id = pcall(getPropertyFromGroup, 'notes', i, 'ID')
        local p = ok and B.P[id] or nil
        if p ~= nil then
            set('notes', i, 'copyX', true); set('notes', i, 'copyY', true); set('notes', i, 'copyAlpha', true)
            set('notes', i, 'visible', true)
            set('notes', i, 'angle', 0)
            set('notes', i, 'scale.x', 1)
            if p.isSustainNote then
                local isEnd = string.sub(p.animation.curAnim.name, -3) == 'end'
                set('notes', i, 'scale.y', isEnd and 1 or headS * Conductor.stepCrochet / 100 * 1.05 * speed)
                set('notes', i, 'flipY', downscroll == true)
                pcall(updateHitboxFromGroup, 'notes', i)
            else
                set('notes', i, 'scale.y', 1)
                set('notes', i, 'copyAngle', true)
            end
            flat[#flat + 1] = i; flat[#flat + 1] = 0; flat[#flat + 1] = 0; flat[#flat + 1] = -1; flat[#flat + 1] = -1
        end
    end
    if #flat > 0 and HXOK then pcall(runHaxeFunction, 'gxClip', {flat}) end
    if HXOK then pcall(runHaxeFunction, 'gxSplashReset', {}) end
    if B.strumsReady and B.home ~= nil then
        for k = 0, 7 do
            local h = B.home[k]
            if h ~= nil then
                if type(h.x) == 'number' then set('strumLineNotes', k, 'x', h.x) end
                if type(h.y) == 'number' then set('strumLineNotes', k, 'y', h.y) end
                set('strumLineNotes', k, 'alpha', 1)
                set('strumLineNotes', k, 'scale.x', 1); set('strumLineNotes', k, 'scale.y', 1)
            end
            set('strumLineNotes', k, 'sustainReduce', true)
        end
    end
end

local function fail()
    if FAILED then return end
    FAILED = true
    ON = false
    pcall(release)
end

local strikes = {}
local function strike(key, ok)
    if ok then strikes[key] = 0; return end
    strikes[key] = (strikes[key] or 0) + 1
    if strikes[key] >= 30 then fail() end
end

local function start()
    FlxG.save.data.downscroll = downscroll == true
    PlayState.SONG.song = songKey
    local sp = getPropertyFromClass('states.PlayState', 'SONG.speed')
    if type(sp) ~= 'number' or sp <= 0 then sp = getProperty('songSpeed') or 1 end
    PlayState.SONG.speed = sp
    setProperty('spawnTime', 5000)
    Conductor.stepCrochet = getPropertyFromClass('backend.Conductor', 'stepCrochet') or 100
    resetMoving(FlxG.save.data.downscroll)
    runHaxeCode(HX2D)
    HXOK = type(runHaxeFunction('gxNoteState', {})) == 'table'
    B.strumsReady = false
    if strumsExist() then
        B.initStrums()
        B.strumsReady = true
        for k = 0, 7 do applyStrum(k) end
        qflush()
    end
    ON = true
end

function onCreatePost()
    if not CFG.enabled then return end
    if string.lower(songName or '') ~= songKey then return end
    if CFG.skipOnEasy and string.lower(difficultyName or '') == 'easy' then return end
    if not pcall(start) then fail() end
end

function onSpawnNote(i, noteData, noteType, isSustainNote, strumTime)
    if not ON then return end
    PUT, putN = {}, 0
    pcall(B.registerNote, i, strumTime, noteData, isSustainNote)
    qflush()
end

local function markHit(i)
    if type(i) ~= 'number' or i < 0 then return end
    local p = B.P[getPropertyFromGroup('notes', i, 'ID')]
    if p ~= nil then p.wasGoodHit = true end
end

function goodNoteHit(i, noteData, noteType, isSustainNote)
    if ON then pcall(markHit, i) end
    if not isSustainNote then splashUntil = getSongPosition() + 1000 end
end

function opponentNoteHit(i, noteData, noteType, isSustainNote)
    if ON then pcall(markHit, i) end
end

function onUpdatePost(elapsed)
    if not ON then return end
    Conductor.songPosition = getSongPosition()
    strike('frame', pcall(B.frame))
    if HXOK and getSongPosition() < splashUntil then runHaxeFunction('gxSplashSync', {}) end
end

function galaxySettle()
    fail()
end
