local CFG = {
    timeOffset  = 0,
    easyOff     = true,
    windowScale = 1.0,
    strobe      = true,
    bottomRow   = nil,
    spawnAhead  = 5000,
}

local HX = [[
function gxNoteIds() {
    var out = [];
    for (o in game.notes.members) out.push(o == null ? -1 : o.ID);
    return out;
}

function gxNoteInfo(idx) {
    var out = [];
    var m = game.notes.members;
    for (k in idx) {
        var o = m[Std.int(k)];
        if (o == null) {
            for (f in 0...7) out.push(null);
            continue;
        }
        out.push(o.strumTime);
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(o.isSustainNote ? 1 : 0);
        out.push(o.height);
        out.push(o.offsetX);
        out.push(o.correctionOffset);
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
            else if (c == 6) o.visible = v;
            else if (c == 11) o.ID = Std.int(v);
            else if (c == 12) o.copyX = v;
            else if (c == 13) o.copyY = v;
        }
        k += 4;
    }
    return true;
}
]]

local HXOK = false
local IDS = nil
local PUT, putN = {}, 0
local PUTF = {[0] = 'x', [1] = 'y', [2] = 'angle', [6] = 'visible', [11] = 'ID', [12] = 'copyX', [13] = 'copyY'}
local PUTG = {[0] = 'notes', 'strumLineNotes'}

local function readIds()
    IDS = HXOK and runHaxeFunction('gxNoteIds', {}) or nil
    if type(IDS) ~= 'table' then IDS = nil end
end

local function noteCount()
    if IDS then return #IDS end
    return getProperty('notes.length') or 0
end

local function noteId(i)
    if IDS then return IDS[i + 1] end
    return getPropertyFromGroup('notes', i, 'ID')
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

local INFO = {strumTime = 1, noteData = 2, mustPress = 3, isSustainNote = 4, height = 5, offsetX = 6,
    correctionOffset = 7}
local INFOBOOL = {mustPress = true, isSustainNote = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 7} end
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
        return v
    end
end

local fmod = math.fmod
local function rd2(v) return math.floor(v * 100 + 0.5) / 100 end
local function I(v) if v >= 0 then return math.floor(v) end return -math.floor(-v) end
local function fastSin(n)
    n = n * 0.3183098862
    if n > 1 then
        n = n - 2 * math.floor(math.ceil(n) / 2)
    elseif n < -1 then
        n = n + 2 * math.floor(math.ceil(-n) / 2)
    end
    if n > 0 then return n * (3.1 + n * (0.5 + n * (-7.2 + n * 3.6))) end
    return n * (3.1 - n * (0.5 + n * (7.2 + n * 3.6)))
end
local function fastCos(n) return fastSin(n + 1.570796327) end

local S = {
    ready = false, disabled = false, taken = false, paused = false,
    W = 1280, H = 720, U = true, D = false,
    YT = 50, YB = 570, Cy = 310, Hh = 260, home = 50,
    homeX = {[0] = {}, [1] = {}},
    tx = {[0] = {}, [1] = {}}, ty = {[0] = {}, [1] = {}},
    wx = {}, wy = {}, y0 = {},
    sy = 50, sl = 50,
    notes = {}, nextId = 0, corrUp = nil, swag = 112,
    k = 1, stage = {1280, 720}, res = {0, 0, 1280, 720},
    win = {x = 0, y = 0, w = 1280, h = 720}, mode = 'R',
    hudX = 0, camz = 1, hz = 1, defz = nil, base = 1, count = 0, pos = {0, 0},
    dt = 1 / 60, cv = {}, cur = {},
}

local function flick(p)
    if CFG.strobe then return fmod(p, 40) < 20 end
    return true
end

local function winReset()
    local r = S.res
    S.win.x, S.win.y, S.win.w, S.win.h = r[1], r[2], r[3], r[4]
    S.hudX, S.camz, S.hz, S.mode = 0, 1, 1, 'R'
end

local function moveWindow(p)
    local w = S.win
    local sw, sh = S.stage[1], S.stage[2]
    local D = S.D
    local r = S.res
    local function size(a, b) w.w, w.h = a, b end
    if p < 5393.258426966292 then
        S.mode = 'R'
    elseif p >= 5393.258426966292 and p < 10702.247191011236 then
        local tar0, tar1 = I(sw / 2 - 320), I(sh / 2 - 180)
        local q = (10702.247191011236 - p) / 5308.98876404
        w.w = I(640 + q * (r[3] - 640))
        w.h = I(360 + q * (r[4] - 360))
        w.x = I(tar0 + q * (r[1] - tar0))
        w.y = I(tar1 + q * (r[2] - tar1))
    elseif p >= 10786.516853932584 and p < 16089.887640449437 then
        local bef0, bef1 = I(sw / 2 - 320), I(sh / 2 - 180)
        local tar0, tar1 = I(sw / 2 - 320), I(sh * 3 / 10 - 180)
        size(640, 360)
        local q = (16089.887640449437 - p) / 5303.37078652
        w.x = I(tar0 + q * (bef0 - tar0))
        w.y = I(tar1 + q * (bef1 - tar1))
    elseif p >= 16179.775280898875 and p < 25617.977528089887 then
        size(640, 360)
        w.x = I(fastSin((p - 16179.775280898875) / 2696.62921348 * 3.1415926535) * (sw * 2 / 10) + sw / 2 - 320)
        w.y = I(fastCos((p - 16179.775280898875) / 2696.62921348 * 3.1415926535) * (sh * -2 / 10) + sh / 2 - 180)
    elseif p >= 25617.977528089887 and p < 26629.213483146068 then
        size(640, 360)
        w.x = I(sw * 3 / 10 - 320)
        w.y = I(sh / 2 - 180)
    elseif p >= 26629.213483146068 and p < 26882.02247191011 then
        size(640, 360)
        w.x = I(sw * 3 / 10 - 320)
        w.y = I((sh / -4) - 180 + (26882.02247191011 - p) / 252.808988764 * (sh / 2 + sh / 4))
    elseif p >= 26966.29213483146 and p < 37673.49636483807 then
        size(640, 360)
        if p < 27303.370786516854 then
            w.x = I(sw - (p - 26966.29213483146) / 337.078651685 * 320)
            w.y = I(sh / 2 - 180)
        elseif p < 32022.47191011236 then
            w.x = I(sw - 320 - (p - 27303.370786516854) / 4719.1011236 * 160)
            w.y = I(sh / 2 - 180)
        elseif p < 32359.55056179775 then
            w.x = I(sw - 480 - (p - 32022.47191011236) / 337.078651685 * (sw - 320))
            w.y = I(sh / 2 - 180)
        else
            w.x = I(-160 - (p - 33707.86516853933) / 4719.1011236 * 160)
        end
        w.y = I(sh / 2 - 180)
    elseif p >= 37752.808988764045 and p < 48117.9775281 then
        if I((p - 37752.808988764045) / 674.15730337) >= S.count then
            S.pos = {getRandomInt(480, sw - 480), getRandomInt(270, sh - 270)}
            S.count = S.count + 1
        end
        if I((p - 37752.808988764045) / 337.078651685) % 2 == 0 then
            size(960, 540)
        else
            w.w = I(960 - fmod(p - 37752.808988764045, 337.078651685) / 337.078651685 * 640)
            w.h = I(540 - fmod(p - 37752.808988764045, 337.078651685) / 337.078651685 * 360)
        end
        w.x = I(S.pos[1] - w.w / 2)
        w.y = I(S.pos[2] - w.h / 2)
    elseif p >= 48117.9775281 and p < 48455.05617977528 then
        size(960, 540)
        if D then
            w.x = I(S.pos[1] - 480)
            w.y = I(S.pos[2] + (p - 48117.9775281) / 337.078651685 * (sh * (-0.3) - S.pos[2]) - 270)
        else
            w.x = I(S.pos[1] - 480)
            w.y = I(S.pos[2] + (p - 48117.9775281) / 337.078651685 * (sh * 1.3 - S.pos[2]) - 270)
        end
    elseif p >= 48539.32584269663 and p < 70112.3595505 then
        S.count = 0
        S.mode = 'F'
        size(480, 640)
        S.camz = 0.9
        if p < 48707.86516853933 then
            if D then
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (1.3) - ((p - 48539.32584269663) / 168.539325843) * (sh * 0.8) - 320)
            else
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (-0.3) + ((p - 48539.32584269663) / 168.539325843) * (sh * 0.8) - 320)
            end
            S.hudX = 320
        elseif p < 58988.76404494382 then
            if D then
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (0.5) - ((p - 48707.86516853933) / 10280.8988764) * 144 - 320)
            else
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (0.5) + ((p - 48707.86516853933) / 10280.8988764) * 144 - 320)
            end
            S.hudX = 320
        elseif p < 59325.84269662921 then
            if D then
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (0.5) - 144 - ((p - 58988.76404494382) / 337.078651685) * (sh * 0.8 - 144) - 320)
            else
                w.x = I(sw * 0.3 - 240)
                w.y = I(sh * (0.5) + 144 + ((p - 58988.76404494382) / 337.078651685) * (sh * 0.8 - 144) - 320)
            end
            S.hudX = 320
        elseif p < 59494.38202247191 then
            if D then
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (1.3) - ((p - 59325.84269662921) / 168.539325843) * (sh * 0.8) - 320)
            else
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (-0.3) + ((p - 59325.84269662921) / 168.539325843) * (sh * 0.8) - 320)
            end
            S.hudX = -260
        elseif p < 69775.28089887642 then
            if D then
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (0.5) - ((p - 59494.38202247191) / 10280.8988764) * 144 - 320)
            else
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (0.5) + ((p - 59494.38202247191) / 10280.8988764) * 144 - 320)
            end
            S.hudX = -260
        elseif p < 70112.3595505 then
            if D then
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (0.5) - 144 - ((p - 69775.28089887642) / 337.078651685) * (sh * 0.8 - 144) - 320)
            else
                w.x = I(sw * 0.7 - 240)
                w.y = I(sh * (0.5) + 144 + ((p - 69775.28089887642) / 337.078651685) * (sh * 0.8 - 144) - 320)
            end
            S.hudX = -260
        end
    elseif p >= 70112.35955056181 and p < 70280.8988764045 then
        S.hudX = 0
        S.camz = 1
        S.mode = 'R'
        size(640, 360)
        w.x = I(sw / 2 - 320)
        w.y = I(sh - (p - 70112.35955056181) / 168.539325843 * (sh / 2 + 55))
    elseif p >= 70280.8988764045 and p < 91595.50561797764 then
        size(640, 360)
        if p >= 80898.87640449445 then
            w.x = I(sw / 2 + fastSin(((p - 80898.87640449445) / 1348.31460674) * 3.1415926535) * sw / 5 - 320)
            w.y = I(sh / 2 + fastSin(((p - 70280.8988764045) / 1348.31460674 - 0.5) * 3.1415926535) * 125 - 180)
        else
            w.x = I(sw / 2 - 320)
            w.y = I(sh / 2 + fastSin(((p - 70280.8988764045) / 1348.31460674 - 0.5) * 3.1415926535) * 125 - 180)
        end
    elseif p >= 91685.3932584271 and p < 102471.91011235974 then
        size(640, 360)
        if flick(p) then
            w.x = I(fastSin(((p - 16179.775280898875) / 2696.62921348 + 1) * 3.1415926535) * (sw * 2 / 10) + sw / 2 - 320)
            w.y = I(fastCos(((p - 16179.775280898875) / 2696.62921348 + 1) * 3.1415926535) * (sh * -2 / 10) + sh / 2 - 180)
        else
            w.x = I(fastSin((p - 16179.775280898875) / 2696.62921348 * 3.1415926535) * (sw * 2 / 10) + sw / 2 - 320)
            w.y = I(fastCos((p - 16179.775280898875) / 2696.62921348 * 3.1415926535) * (sh * -2 / 10) + sh / 2 - 180)
        end
    elseif p >= 102471.91011235974 and p < 113258.42696629238 then
        size(640, 360)
        if fmod(p - 102471.91011235974, 674.157303371) < 337.078651685 then
            w.x = I(sw * 4 / 10 + (fmod(p - 102471.91011235974, 337.078651685) / 337.078651685) * sw / 5 - 320)
            w.y = I(sh / 2 - math.abs(fastSin(fmod(p - 102471.91011235974, 337.078651685) / 337.078651685 * 3.1415926)) * sh / 10 - 180)
        else
            w.x = I(sw * 6 / 10 - (fmod(p - 102471.91011235974, 337.078651685) / 337.078651685) * sw / 5 - 320)
            w.y = I(sh / 2 - math.abs(fastSin(fmod(p - 102471.91011235974, 337.078651685) / 337.078651685 * 3.1415926)) * sh / 10 - 180)
        end
    elseif p >= 113258.42696629238 and p < 123707.86516853962 then
        size(640, 360)
        if fmod(p - 102471.91011235974, 674.157303371) < 337.078651685 then
            w.x = I(sw / 2 - 640)
            w.y = I(sh / 2 - 180)
        else
            w.x = I(sw / 2)
            w.y = I(sh / 2 - 180)
        end
    elseif p >= 123707.86516853962 and p < 156235.95505617998 then
        S.count = 0
        S.mode = 'F'
        if p < 145617.97752809015 then S.camz = 0.9 end
        if p < 124044.94382022502 then
            w.w, w.h = 480, 1
            w.x = I(sw * 0.3 - 240)
            w.y = I(sh / 2 - 320)
            S.hudX = 320
        elseif p < 124213.48314606771 then
            w.w = 480
            w.h = I((p - 124044.94382022502) / 168.539325843 * 640)
            w.x = I(sw * 0.3 - 240)
            w.y = I(sh / 2 - 320)
            S.hudX = 320
        elseif p < 134494.38202247224 then
            w.w = 480
            w.h = 640 + I((p - 124213.48314606771) / 10280.8988764 * 80)
            w.x = I(sw * 0.3 - 240)
            w.y = I(sh / 2 - 320)
            S.hudX = 320
        elseif p < 134662.92134831494 then
            w.w = 480
            w.h = 720 - I((p - 134494.38202247224) / 168.539325843 * 719)
            w.x = I(sw * 0.3 + (p - 134494.38202247224) / 168.539325843 * (sw * 0.4)) - 240
            w.y = I(sh / 2 - 320)
            S.hudX = 320
        elseif p < 134831.46067415763 then
            w.w, w.h = 480, 1
            w.x = I(sw * 0.7) - 240
            w.x = I(sh / 2 - 320)
            S.hudX = 320
        elseif p < 135000.00000000032 then
            w.w = 480
            w.h = I((p - 134831.46067415763) / 168.539325843 * 640)
            w.x = I(sw * 0.7) - 240
            w.y = I(sh / 2 - 320)
            S.hudX = -260
        elseif p < 145280.89887640477 then
            w.w = 480
            w.h = 640 + I((p - 135000.00000000032) / 10280.8988764 * 80)
            w.x = I(sw * 0.7) - 240
            w.y = I(sh / 2 - 320)
            S.hudX = -260
        elseif p < 145449.43820224746 then
            w.w = 480 + I((p - 145280.89887640477) / 168.539325843 * 160)
            w.h = 720 - I((p - 145280.89887640477) / 168.539325843 * 719)
            w.x = I(sw * 0.7 - 240 - (p - 145280.89887640477) / 168.539325843 * (sw * 0.2 + 80))
            w.y = I(sh / 2 - 320 + (p - 145280.89887640477) / 168.539325843 * 140)
            S.hudX = -260
        elseif p < 145617.97752809015 then
            w.w, w.h = 640, 1
            w.x = I(sw / 2) - 320
            w.y = I(sh / 2 - 180)
            S.hudX = -260
        elseif p < 145786.51685393284 then
            w.w = 640
            w.h = I((p - 145617.97752809015) / 168.539325843 * 320)
            w.x = I(sw / 2) - 320
            w.y = I(sh / 2 - 180)
            S.hudX = 0
            S.camz = 0.45
            S.defz = S.base * 0.5
        elseif p < 156067.4157303373 then
            w.w = 640
            w.h = 320 + I((p - 145786.51685393284) / 10280.8988764 * 40)
            w.x = I(sw / 2) - 320
            w.y = I(sh / 2 - 180)
            S.hudX = 0
            S.camz = 0.5
            S.defz = S.base * 0.5
        else
            size(640, 360)
            w.x = I(sw / 2 - 320)
            w.y = I(sh / 2 - (p - 156067.4157303373) / 168.539325843 * sh / 5) - 180
            S.hudX = 0
            S.camz = 0.5
            S.defz = S.base * 0.5
        end
    elseif p >= 156404.49438202268 and p < 167106.74157303385 then
        S.camz = 1
        S.defz = S.base
        S.mode = 'R'
        size(640, 360)
        w.x = I(fastSin((p - 156404.49438202268) / 2696.62921348 * 3.1415926535) * (sw * 2 / 10) + sw / 2 - 320)
        w.y = I(fastCos((p - 156404.49438202268) / 2696.62921348 * 3.1415926535) * (sh * -2 / 10) + sh / 2 - 180)
    elseif p >= 167191.0112359552 and p < 172584.26966292146 then
        size(640, 360)
        local c = I((p - 167191.0112359552) / 337.078651685) % 4
        local ph = fmod(p - 167191.0112359552, 337.078651685)
        if c == 0 then
            if flick(p) then
                w.x = I(sw / 2 - 480)
                w.y = I(sh / 2 - 360)
            else
                w.x = I(sw / 2 - 160)
                w.y = I(sh / 2)
            end
        elseif c == 1 then
            if flick(p) then
                w.x = I(sw / 2 - 480 + 320 * ph / 337.078651685)
                w.y = I(sh / 2 - 360)
            else
                w.x = I(sw / 2 - 160 - 320 * ph / 337.078651685)
                w.y = I(sh / 2)
            end
        elseif c == 2 then
            if flick(p) then
                w.x = I(sw / 2 - 160)
                w.y = I(sh / 2 - 360)
            else
                w.x = I(sw / 2 - 480)
                w.y = I(sh / 2)
            end
        else
            if flick(p) then
                w.x = I(sw / 2 - 160)
                w.y = I(sh / 2 - 360 + 360 * ph / 337.078651685)
            else
                w.x = I(sw / 2 - 480)
                w.y = I(sh / 2 - 360 * ph / 337.078651685)
            end
        end
    elseif p >= 172584.26966292146 and p < 177977.52808988772 then
        size(640, 360)
        if fmod(p, 1348.31460674) < 674.15730337 then
            if flick(p) then
                w.x = I(sw / 2 + 320 * fastSin(fmod(p, 674.15730337) / 674.15730337 * 3.1415926535) - 320)
                w.y = I(sh / 2 - 180)
            else
                w.x = I(sw / 2 - 320 * fastSin(fmod(p, 674.15730337) / 674.15730337 * 3.1415926535) - 320)
                w.y = I(sh / 2 - 180)
            end
        else
            if flick(p) then
                w.x = I(sw / 2 - 320)
                w.y = I(sh / 2 + 180 * fastSin(fmod(p, 674.15730337) / 674.15730337 * 3.1415926535) - 180)
            else
                w.x = I(sw / 2 - 320)
                w.y = I(sh / 2 - 180 * fastSin(fmod(p, 674.15730337) / 674.15730337 * 3.1415926535) - 180)
            end
        end
    end
end

local function strumStep(side, lane, p)
    local D, YT, YB, Cy, home = S.D, S.YT, S.YB, S.Cy, S.home
    local x, y = S.tx[side][lane], S.ty[side][lane]
    local hx = S.homeX[side]
    if p >= 48707.86516853933 and p < 58988.76404494382 then
        if D then y = YB + ((p - 48707.86516853933) / 10280.8988764) * 160
        else y = YT - ((p - 48707.86516853933) / 10280.8988764) * 160 end
        S.sl = y
    elseif p >= 59325.84269662921 and p < 59494.38202247191 then
        y = home
        S.sl = y
    elseif p >= 59494.38202247191 and p < 69775.28089887642 then
        if D then y = YB + ((p - 59494.38202247191) / 10280.8988764) * 160
        else y = YT - ((p - 59494.38202247191) / 10280.8988764) * 160 end
        S.sl = y
    elseif p >= 70112.35955056181 and p < 70280.8988764045 then
        y = home
        S.sl = y
    elseif p >= 70280.8988764045 and p < 91595.50561797764 then
        y = Cy - fastSin(((p - 70280.8988764045) / 1348.31460674 - 0.5) * 3.1415926535) * S.Hh
        S.sl = y
        S.sy = y
    elseif p >= 91685.3932584271 and p < 93033.70786516868 then
        y = home
        S.sl = y
    elseif p >= 124044.94382022502 and p < 145617.977528 then
        if fmod(p - 124044.94382022502, 2696.62921348) < 1348.31460674 then x = hx[lane] else x = hx[3 - lane] end
        if D then S.sy = YB - fmod(p - 124044.94382022502, 1348.31460674) / 1348.31460674 * 1230
        else S.sy = YT + fmod(p - 124044.94382022502, 1348.31460674) / 1348.31460674 * 1230 end
    elseif p >= 145617.97752809015 and p < 156067.4157303373 then
        x = hx[lane]
    elseif p >= 156067.4157303373 and p < 156235.95505617998 then
        y = home + (p - 156067.4157303373) / 168.539325843 * (Cy - home)
        S.sl = y
    elseif p >= 167191.0112359552 and p < 172584.26966292146 then
        if fmod(p, 2696.62921348) < 1348.31460674 then
            y = YT + (YB - YT) * fmod(p, 1348.31460674) / 1348.31460674
        else
            y = YB - (YB - YT) * fmod(p, 1348.31460674) / 1348.31460674
        end
    elseif p >= 172584.26966292146 and p < 177977.52808988772 then
        y = home
        S.sl = y
        x = hx[lane]
    end
    S.tx[side][lane], S.ty[side][lane] = x, y
end

local function noteRow(info, p, spd, rate)
    local t = info.t - CFG.timeOffset
    local side, nd = info.side, info.nd
    local D = S.D
    local d = (p - t) / rate
    local k = 0.45 * rd2(spd)
    local hx = S.homeX[side]
    local x, y = hx[nd]
    local hidden, spin = false, false
    local function standard()
        if D then return S.sl + d * k end
        return S.sl - d * k
    end
    if p >= 70280.8988764045 and p < 91595.50561797764 then
        local f = (S.Cy - S.sy) / S.Hh
        y = S.sy - d * (0.45 * rd2(f * spd))
    elseif p >= 124044.94382022502 and p < 145617.977528 then
        y = standard()
        local first = fmod(p - 124044.94382022502, 2696.62921348) < 1348.31460674
        local c
        if not D then c = (first and y <= S.sy) or ((not first) and y > S.sy)
        else c = (first and y >= S.sy) or ((not first) and y < S.sy) end
        if c then x = hx[nd] else x = hx[3 - nd] end
    elseif t >= 145617 and t < 156236 then
        x = hx[nd]
        spin = not info.sus
        y = standard()
    elseif t >= 156404 and t < 168456 and p < 167191.0112359552 then
        local sw, sh = S.stage[1], S.stage[2]
        local ph = (t - 156404.49438202268) / 2696.62921348 * 3.1415926535
        x = hx[nd] + (fastSin(ph) * (sw * 2 / 10) + sw / 2 - S.win.x - 320) * 2
        y = S.sl + (fastCos(ph) * (sh * -2 / 10) + sh / 2 - S.win.y - 180) * 2
    elseif p >= 167191.0112359552 and p < 172584.26966292146 then
        local tm, tq = fmod(t, 2696.62921348), fmod(t, 1348.31460674)
        local a = d * k
        if tm < 1348.31460674 then
            if tq < 674.157303371 then y = S.YT + (S.YB - S.YT) * tq / 1348.31460674 - a
            else y = S.YT + (S.YB - S.YT) * tq / 1348.31460674 + a end
        elseif tq < 674.157303371 then
            y = S.YB - (S.YB - S.YT) * tq / 1348.31460674 + a
        else
            y = S.YB - (S.YB - S.YT) * tq / 1348.31460674 - a
        end
    else
        y = standard()
    end
    if p >= 70280.8988764045 and p < 91595.50561797764 then
        local f = (S.Cy - S.sy) / S.Hh
        hidden = math.abs((info.y or y) - S.Cy) > math.abs(f) * (S.H / 2)
    elseif t >= 156404 and t < 168456 and p < 167191.0112359552 then
        hidden = p < 156404 or (t - p) > 2696.62921348
    end
    return x, y, hidden, spin
end

local function registerNote(i)
    S.nextId = S.nextId + 1
    local get = noteReader(i)
    local sus = (get('isSustainNote') == true)
    local info = {
        t    = get('strumTime'),
        must = (get('mustPress') == true),
        nd   = get('noteData'),
        sus  = sus,
        h    = get('height'),
        offX = get('offsetX') or 0,
        taken = false, ang = 0,
    }
    info.side = info.must and 1 or 0
    if sus then
        local corr = get('correctionOffset')
        if type(corr) == 'number' and corr > 0 then S.corrUp = corr end
    elseif S.corrUp == nil and type(info.h) == 'number' then
        S.corrUp = info.h / 2
    end
    qset(0, i, 11, S.nextId)
    S.notes[S.nextId] = info
    return info
end

local function takeNote(i, info)
    if info.taken then return end
    qset(0, i, 12, false)
    qset(0, i, 13, false)
    info.taken = true
end

local function placeNote(i, info, p, spd, rate)
    local x, y, hidden, spin = noteRow(info, p, spd, rate)
    info.hidden = hidden
    if spin then
        if not info.spin then
            setPropertyFromGroup('notes', i, 'copyAngle', false)
            info.spin = true
        end
        info.ang = info.ang + 300 * S.dt
        if info.la ~= info.ang then qset(0, i, 2, info.ang); info.la = info.ang end
    end
    if info.sus then
        if S.D then
            y = y - (info.h - S.swag / 2)
        else
            y = y + (S.corrUp or 55)
        end
    end
    info.y = y - ((info.sus and (S.D and -(info.h - S.swag / 2) or (S.corrUp or 55))) or 0)
    x = x + info.offX
    if info.lx ~= x then qset(0, i, 0, x); info.lx = x end
    if info.ly ~= y then qset(0, i, 1, y); info.ly = y end
    local vis = not hidden
    if info.lv ~= vis then qset(0, i, 6, vis); info.lv = vis end
end

local function placeAll(p, spd, rate)
    readIds()
    for i = 0, noteCount() - 1 do
        local info = S.notes[noteId(i)]
        if info == nil then info = registerNote(i) end
        if not info.taken then takeNote(i, info) end
        placeNote(i, info, p, spd, rate)
    end
end

local function initStrums()
    local n = getProperty('strumLineNotes.length')
    if n == nil or n < 8 then return false end
    S.W, S.H = screenWidth or 1280, screenHeight or 720
    S.D = (downscroll == true)
    S.U = not S.D
    S.YT = 50
    S.YB = CFG.bottomRow or (S.H - 150)
    S.Cy = (S.YT + S.YB) / 2
    S.Hh = (S.YB - S.YT) / 2
    S.home = S.U and S.YT or S.YB
    S.sy, S.sl = S.home, S.home
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x0 = getPropertyFromGroup('strumLineNotes', i, 'x')
        S.homeX[side][lane] = x0
        S.tx[side][lane] = x0
        S.ty[side][lane] = S.home
        S.y0[i] = getPropertyFromGroup('strumLineNotes', i, 'y')
    end
    local sw = getPropertyFromClass('objects.Note', 'swagWidth')
    if type(sw) == 'number' then S.swag = sw end
    S.k = math.max(0.5, math.min(1.25, CFG.windowScale or 1))
    S.stage = {math.floor(S.W / S.k), math.floor(S.H / S.k)}
    S.res = {0, 0, S.stage[1], S.stage[2]}
    winReset()
    S.ready = true
    return true
end

local function writeStrums()
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x, y = S.tx[side][lane], S.ty[side][lane]
        if S.wx[i] ~= x then qset(1, i, 0, x); S.wx[i] = x end
        if S.wy[i] ~= y then qset(1, i, 1, y); S.wy[i] = y end
    end
end

local function speedNow()
    local sp = getProperty('songSpeed') or scrollSpeed or 1
    local rate = playbackRate or 1
    return sp, (rate ~= 0) and rate or 1
end

local FR = {'T', 'B', 'L', 'R'}
local BIG = 6000

local function put(name, v)
    if S.cv[name] ~= v then setProperty(name, v); S.cv[name] = v end
end

local function frameShow(vis, w)
    w = w or put
    for index, pre in ipairs({'cyberG', 'cyberH'}) do
        for frameIndex, k in ipairs(FR) do w(pre .. k .. '.visible', vis) end
    end
end

local function frameSet(pre, cx, cy, sig, z, Wx, Wy, Ww, Wh)
    local W, H = S.W, S.H
    local d = 1 / (sig * z)
    local ux0, ux1 = W / 2 + (Wx - cx) * d, W / 2 + (Wx + Ww - cx) * d
    local uy0, uy1 = H / 2 + (Wy - cy) * d, H / 2 + (Wy + Wh - cy) * d
    local function r(k, x, y, w, h)
        local t = pre .. k
        put(t .. '.x', x); put(t .. '.y', y)
        put(t .. '.scale.x', math.max(w, 0)); put(t .. '.scale.y', math.max(h, 0))
    end
    r('T', -BIG, -BIG, 2 * BIG, uy0 + BIG)
    r('B', -BIG, uy1, 2 * BIG, BIG - uy1)
    r('L', -BIG, uy0, ux0 + BIG, uy1 - uy0)
    r('R', ux1, uy0, BIG - ux1, uy1 - uy0)
end

local function applyView()
    local W, H, k, w = S.W, S.H, S.k, S.win
    local Wx, Wy, Ww, Wh = w.x * k, w.y * k, w.w * k, w.h * k
    local s
    if S.mode == 'R' then s = math.min(Ww / W, Wh / H) else s = k end
    if s < 0.01 then s = 0.01 end
    local gx, gy = Wx + Ww / 2 - W / 2, Wy + Wh / 2 - H / 2
    put('camGame.x', gx); put('camGame.y', gy)
    put('camGame.flashSprite.scaleX', s); put('camGame.flashSprite.scaleY', s)
    put('camHUD.x', gx + s * S.hudX); put('camHUD.y', gy)
    put('camHUD.flashSprite.scaleX', s * S.hz); put('camHUD.flashSprite.scaleY', s * S.hz)
    if S.mode == 'F' then
        local zg = math.max(0.15, tonumber(getProperty('camGame.zoom')) or 1)
        local zh = math.max(0.15, tonumber(getProperty('camHUD.zoom')) or 1)
        frameSet('cyberG', Wx + Ww / 2, Wy + Wh / 2, s, zg, Wx, Wy, Ww, Wh)
        frameSet('cyberH', Wx + Ww / 2 + s * S.hudX, Wy + Wh / 2, s * S.hz, zh, Wx, Wy, Ww, Wh)
        frameShow(true)
    else
        frameShow(false)
    end
end

local function viewIdentity(safe)
    local w = put
    if safe then w = function(n, v) pcall(put, n, v) end end
    w('camGame.x', 0); w('camGame.y', 0)
    w('camGame.flashSprite.scaleX', 1); w('camGame.flashSprite.scaleY', 1)
    w('camHUD.x', 0); w('camHUD.y', 0)
    w('camHUD.flashSprite.scaleX', 1); w('camHUD.flashSprite.scaleY', 1)
    frameShow(false, w)
end

local function release()
    local function try(...) pcall(setPropertyFromGroup, ...) end
    viewIdentity(true)
    if S.defz ~= nil then pcall(setProperty, 'defaultCamZoom', S.base) end
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        try('strumLineNotes', i, 'x', S.homeX[side][lane])
        try('strumLineNotes', i, 'y', S.y0[i])
    end
    local ok, n = pcall(getProperty, 'notes.length')
    if ok and type(n) == 'number' then
        for i = 0, n - 1 do
            local okid, id = pcall(getPropertyFromGroup, 'notes', i, 'ID')
            local info = okid and S.notes[id] or nil
            if info and info.taken then
                try('notes', i, 'copyX', true)
                try('notes', i, 'copyY', true)
                try('notes', i, 'visible', true)
                if info.spin then try('notes', i, 'copyAngle', true) end
            end
        end
    end
end

local function fail()
    if S.disabled then return end
    S.disabled = true
    pcall(release)
end

local strikes = {}
local function strike(key, ok)
    if ok then strikes[key] = 0; return end
    strikes[key] = (strikes[key] or 0) + 1
    if strikes[key] >= 30 then fail() end
end

local function isEasy()
    local dn = difficultyName
    if type(dn) == 'string' and dn ~= '' then return string.lower(dn) == 'easy' end
    return difficulty == 0
end

local function create()
    if CFG.easyOff and isEasy() then
        S.disabled = true
        return
    end
    if CFG.spawnAhead then setProperty('spawnTime', CFG.spawnAhead) end
    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteIds', {})) == 'table'
    S.base = getProperty('defaultCamZoom') or 1
    for index, pre in ipairs({'cyberG', 'cyberH'}) do
        for frameIndex, k in ipairs(FR) do
            local tag = pre .. k
            makeLuaSprite(tag, nil, 0, 0)
            makeGraphic(tag, 1, 1, '000000')
            setObjectCamera(tag, pre == 'cyberG' and 'camGame' or 'camHUD')
            setScrollFactor(tag, 0, 0)
            setProperty(tag .. '.origin.x', 0); setProperty(tag .. '.origin.y', 0)
            setProperty(tag .. '.visible', false)
            addLuaSprite(tag, true)
        end
    end
    S.cv = {}
end

local function spawn(membersIndex)
    local info = registerNote(membersIndex)
    if S.taken then
        takeNote(membersIndex, info)
        local sp, rate = speedNow()
        placeNote(membersIndex, info, getSongPosition() - CFG.timeOffset, sp, rate)
    end
    qflush()
end
local takeAt = 70000
local function update(elapsed)
    if S.paused then return end
    if not S.ready then
        if getSongPosition() < 0 then return end
        if not initStrums() then return end
    end
    S.dt = elapsed or (1 / 60)
    local sp, rate = speedNow()
    local p = getSongPosition() + (elapsed or 0) * 1000 * rate - CFG.timeOffset
    if not S.taken and p >= takeAt then S.taken = true end
    PUT, putN = {}, 0
    if S.taken then placeAll(p, sp, rate) end
    for i = 0, 7 do strumStep((i < 4) and 0 or 1, i % 4, p) end
    writeStrums()
    qflush()
    moveWindow(p)
    S.hz = S.camz + (S.hz - S.camz) * (0.95 ^ (S.dt * 60))
    if S.defz ~= nil and S.cur.defz ~= S.defz then setProperty('defaultCamZoom', S.defz); S.cur.defz = S.defz end
end

function onCreatePost()
    if not pcall(create) then fail() end
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    if S.disabled or not S.ready then return end
    pcall(spawn, membersIndex)
end

function onUpdate(elapsed)
    if S.disabled then return end
    strike('update', pcall(update, elapsed))
end

function onUpdatePost(elapsed)
    if S.disabled or S.paused or not S.ready then return end
    strike('view', pcall(applyView))
end

local function back()
    if S.disabled or not S.ready then return end
    winReset()
    viewIdentity()
end

function onPause()
    if S.disabled then return end
    S.paused = true
    if not pcall(back) then fail() end
end

function onResume()
    S.paused = false
end

function onGameOver()
    if S.disabled then return end
    if not pcall(back) then fail() end
end

function onEndSong()
    if S.disabled then return end
    if not pcall(back) then fail() end
end

function onDestroy()
    if S.disabled or not S.ready then return end
    viewIdentity(true)
end

function galaxySettle()
    fail()
end
