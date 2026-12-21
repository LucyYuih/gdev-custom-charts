local CFG = {
    timeOffset = 0,
    bottomRow  = nil,
    flashes    = true,
    spawnAhead = 5000,
}

local T = {
    a0 = 20655.737704918025, a1 = 20819.672131147534, a2 = 20983.60655737704, a3 = 21147.54098360655, a4 = 21311.475409836057,
    e0 = 31475.409836065555, e1 = 31576,
    f0 = 73442.62295081967,  f1 = 74442.62295081967,
    g0 = 104918.0327868854,  g1 = 107540.98360655754, g2 = 108852.45901639361, g3 = 109508.19672131164,
    g4 = 110163.93442622968, g5 = 112786.88524590182, g6 = 115409.836066,
    m0 = 83934.42622950824,  m1 = 94426.22950819682,
    n0 = 94426.22950819682,  nIn = 94508.19672131157, n1 = 104918.0327868854,
    o0 = 115409.83606557397, o1 = 115509.83606557397,
    p0 = 157377.04918032826, p1 = 178273.22404371633,
    q0 = 178360.6557377054,  q1 = 178460.6557377054,
    r0 = 188852.459016394,   r1 = 199344.26229508256,
    s0 = 199344.26229508256, s1 = 209836.065574,
    s1a = 204590.16393442685, s1b = 204640.16393442685, s2a = 207213.114754099, s2b = 207263.114754099,
    t0 = 209836.065574,      t1 = 220327.868852,
    u0 = 220327.8688524597,  u1 = 241229.5081967221,
}
local FLASH = {31475.409836065555, 73442.62295081967, 83934.42622950824, 199344.26229508256,
               204590.16393442685, 209836.06557377113, 220327.8688524597}
local takeAt = 15000
local formO = {[0] = {584, 162}, [1] = {584, 50}, [2] = {696, 50}, [3] = {696, 162}}
local formP = {[0] = {584, 468}, [1] = {584, 356}, [2] = {696, 356}, [3] = {696, 468}}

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
local PUTF = {[0] = 'x', [1] = 'y', [11] = 'ID', [12] = 'copyX', [13] = 'copyY'}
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
local function lerp(a, b, r) return a + r * (b - a) end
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
local PI = 3.1415926

local S = {
    ready = false, disabled = false, taken = false,
    H = 720, U = true, D = false,
    YT = 50, YB = 570, Cy = 310, home = 50,
    homeX = {[0] = {}, [1] = {}}, oc = 260, pc = 900,
    tx = {[0] = {}, [1] = {}}, ty = {[0] = {}, [1] = {}},
    xl = {[0] = {}, [1] = {}},
    sy = 50, yl = {[0] = 50, 50, 50, 50}, pyl = {[0] = 50, 50, 50, 50},
    sdown = false, noclip = false, sh = 110,
    wx = {}, wy = {}, wd = {}, wsr = {},
    notes = {}, nextId = 0, corrUp = nil, y0 = {}, swag = 112,
    flashOn = false, flash = 0, flashIdx = 1, lflash = nil,
}

local function spinCent(t)
    local D, YT, YB, Cy, oc = S.D, S.YT, S.YB, S.Cy, S.oc
    if t >= T.g0 and t < T.g1 then
        local r = (t - T.g0) / 2622.95081967
        return oc, D and lerp(YB, Cy, r) or lerp(YT, Cy, r)
    elseif t >= T.g1 and t < T.g2 then
        return lerp(oc, 1000, (t - T.g1) / 1311.47540983), Cy
    elseif t >= T.g2 and t < T.g3 then
        return lerp(1000, oc, (t - T.g2) / 655.737704917), Cy
    elseif t >= T.g3 and t < T.g4 then
        return lerp(oc, 1000, (t - T.g3) / 655.737704917), Cy
    elseif t >= T.g4 and t < T.g5 then
        local r = (t - T.g4) / 2622.95081967
        return lerp(1000, oc, r), D and lerp(Cy, YT, r) or lerp(Cy, YB, r)
    elseif t >= T.g5 and t < T.g6 then
        local r = (t - T.g5) / 2622.95081967
        return oc, D and lerp(YT, YB, r) or lerp(YB, YT, r)
    end
    return nil
end

local function spos(side, id, p)
    local D, YT, YB, H, sh, home = S.D, S.YT, S.YB, S.H, S.sh, S.home
    local ply = (side == 1)
    local tx, ty, xl = S.tx[side], S.ty[side], S.xl[side]
    if p >= T.a0 and p < T.a1 then
        if not ply then
            local f = (p - T.a0) / 163.93442623
            ty[id] = D and (YB - f * (H - YB)) or (YT - f * (sh - YT))
        end
    elseif p >= T.a1 and p < T.a2 then
        if not ply then
            local f = (p - T.a1) / 163.93442623
            ty[id] = D and (sh - f * (sh - YT)) or (H - f * (H - YB))
        end
    elseif p >= T.a2 and p < T.a3 then
        if ply then
            local f = (p - T.a2) / 163.93442623
            ty[id] = D and (YB - f * (H - YB)) or (YT - f * (sh - YT))
        end
    elseif p >= T.a3 and p < T.a4 then
        if ply then
            local f = (p - T.a3) / 163.93442623
            ty[id] = D and (sh - f * (sh - YT)) or (H - f * (H - YB))
        end
    elseif p >= T.e0 and p < T.e1 then
        ty[id] = home
    elseif p >= T.f0 and p < T.f1 then
        tx[id], ty[id] = formO[id][1], formO[id][2]
    elseif p >= T.g0 and p < T.g6 then
        local cx, cy = spinCent(p)
        local th = p * PI / 163.93442623
        tx[id] = cx + (id - 1.5) * 112 * fastCos(th)
        ty[id] = cy + (1.5 - id) * 112 * fastSin(th)
    elseif p >= T.m0 and p < T.m1 then
        tx[id] = S.homeX[0][id]
        ty[id] = D and (YB - 30 * id) or (YT + 30 * id)
        S.yl[id] = ty[id]
    elseif p >= T.n0 and p < T.n1 then
        if p < T.nIn then
            local f = (p - T.n0) / 81.9672131148
            ty[id] = D and lerp(YB - 30 * id, YB, f) or lerp(YT + 30 * id, YT, f)
        else
            ty[id] = home
        end
        local c = fastCos(p * PI / 655.73770492)
        local x = (ply and S.pc or S.oc) + (id - 1.5) * 112 * c
        tx[id] = x
        xl[id] = x
    elseif p >= T.o0 and p < T.o1 then
        tx[id] = S.homeX[side][id]
        ty[id] = home
    elseif p >= T.p0 and p < T.p1 then
        local fr = fmod(p, 1311.47540984) / 1311.47540984
        ty[id] = D and lerp(YB, YB - 30 * id, fr) or lerp(YT, YT + 30 * id, fr)
        S.yl[id] = ty[id]
    elseif p >= T.q0 and p < T.q1 then
        ty[id] = home
        S.yl[id] = home
    elseif p >= T.r0 and p < T.r1 then
        local c = fastCos(p / 1311.47540984 * PI)
        local x
        if not ply then x = S.homeX[0][0] + 56 * id * (c + 1)
        else x = S.homeX[1][3] - 56 * (3 - id) * (c + 1) end
        tx[id] = x
        xl[id] = x
    elseif p >= T.s0 and p < T.s1 then
        if (p >= T.s1a and p < T.s1b) or (p >= T.s2a and p < T.s2b) then S.sy = home end
        tx[id] = S.homeX[side][id]
        ty[id] = S.sy
    elseif p >= T.t0 and p < T.t1 then
        ty[id] = ply and S.pyl[id] or S.yl[id]
    elseif p >= T.u0 and p < T.u1 then
        ty[id] = home
    end
end

local function pspos(id, p)
    local tx, ty = S.tx[1], S.ty[1]
    if p >= T.f0 and p < T.f1 then
        tx[id], ty[id] = formP[id][1], formP[id][2]
    elseif p >= T.m0 and p < T.m1 then
        tx[id] = S.homeX[1][id]
    elseif p >= T.g0 and p < T.g6 then
        local th = p * PI / 163.93442623
        tx[id] = S.pc + (id - 1.5) * 112 * fastCos(th)
        ty[id] = S.home + (1.5 - id) * 112 * fastSin(th)
    end
end

local function advance(p)
    for side = 0, 1 do
        for id = 0, 3 do spos(side, id, p) end
    end
    for id = 0, 3 do pspos(id, p) end
    if p >= T.a0 and p < T.e0 then S.sdown = not S.D
    elseif p >= T.s0 and p < T.t0 then S.sdown = S.sy > S.Cy
    else S.sdown = S.D end
    S.noclip = (p >= T.f0 and p < T.m0) or (p >= T.g0 and p < T.p0)
end

local function ongood(t, must, nd)
    if t >= 199344 and t < 204427 then
        S.sy = (S.YT + S.YB) - S.sy
    elseif t >= 204590 and t < 209755 then
        S.sy = S.sy + (S.D and -5 or 5)
    elseif t >= 209836 and t < 220164 then
        local dl = S.D and -30 or 30
        if must then S.pyl[nd] = S.pyl[nd] + dl else S.yl[nd] = S.yl[nd] + dl end
    end
end

local function noteRow(info, p, spd, rate)
    local t = info.t - CFG.timeOffset
    local D, YT, YB, H = S.D, S.YT, S.YB, S.H
    local SL = S.home
    local nd, side = info.nd, info.side
    local d = (p - t) / rate
    local x, down, y = S.homeX[side][nd], D
    local K = 0.45 * rd2(spd)

    if t > 20983 and t < 31388 then
        y = D and (YT - d * K) or (YB + d * K)
        down = not D
    elseif t > 115409 and t < 157296 then
        local k2 = 0.45 * rd2(spd / 1.2)
        local ox, pox = S.homeX[0][nd], S.homeX[1][nd]
        local r
        if D then
            y = SL + d * k2
            r = (y - YB) / (-info.h - YB)
        else
            y = SL - d * k2
            r = (y - YT) / (H - YT)
        end
        if info.must then x = pox - r * (pox - ox) else x = ox - r * (ox - pox) end
    elseif t > 73442 and t < 83847 then
        local kx = 0.45 * rd2(spd)
        local row
        if info.must then row = (nd == 0 or nd == 3) and 468 or 356
        else row = (nd == 0 or nd == 3) and 162 or 50 end
        x = (nd == 0 or nd == 1) and (584 + d * kx) or (696 - d * kx)
        y = row
    elseif t >= T.g0 and t < T.g6 then
        local cx, cy = spinCent(t)
        local th = t * PI / 163.93442623
        x = cx + (nd - 1.5) * 112 * fastCos(th)
        y = cy + (1.5 - nd) * 112 * fastSin(th)
    elseif t >= 83934 and t < 94426 then
        y = D and (S.yl[nd] + d * K) or (S.yl[nd] - d * K)
    elseif t >= 94426 and t < 104918 then
        y = D and (SL + d * K) or (SL - d * K)
        x = S.xl[side][nd]
    elseif t >= 157377 and t < 178274 then
        y = D and (S.yl[nd] + d * K) or (S.yl[nd] - d * K)
    elseif t >= 188852 and t < 199257 then
        y = D and (SL + d * K) or (SL - d * K)
        x = S.xl[side][nd]
    elseif t >= 199344 and t < 209755 then
        if S.sy > S.Cy then y = S.sy + d * K else y = S.sy - d * K end
        down = S.sy > S.Cy
    elseif t >= 209836 and t < 220164 then
        local row = info.must and S.pyl[nd] or S.yl[nd]
        y = D and (row + d * K) or (row - d * K)
    elseif t >= 220327 and t < 241230 then
        local k3 = 0.45 * rd2(3)
        y = D and (SL + d * k3) or (SL - d * k3)
    else
        y = D and (SL + d * K) or (SL - d * K)
    end
    return x, y, down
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
        taken = false,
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
    local x, y, down = noteRow(info, p, spd, rate)
    if info.sus then
        if down then
            y = y - (info.h - S.swag / 2)
        else
            y = y + (S.corrUp or 55)
        end
        if info.flip ~= down then
            setPropertyFromGroup('notes', i, 'flipY', down)
            info.flip = down
        end
    end
    x = x + info.offX
    if info.lx ~= x then qset(0, i, 0, x); info.lx = x end
    if info.ly ~= y then qset(0, i, 1, y); info.ly = y end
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
    S.H = screenHeight or 720
    S.D = (downscroll == true)
    S.U = not S.D
    S.YT = 50
    S.YB = CFG.bottomRow or (S.H - 150)
    S.Cy = (S.YT + S.YB) / 2
    S.home = S.U and S.YT or S.YB
    S.sy = S.home
    for k = 0, 3 do S.yl[k] = S.home; S.pyl[k] = S.home end
    S.sh = getPropertyFromGroup('strumLineNotes', 0, 'height') or 110
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x0 = getPropertyFromGroup('strumLineNotes', i, 'x')
        S.homeX[side][lane] = x0
        S.tx[side][lane] = x0
        S.ty[side][lane] = S.home
        S.xl[side][lane] = x0
        S.y0[i] = getPropertyFromGroup('strumLineNotes', i, 'y')
    end
    for side = 0, 1 do
        local c = (S.homeX[side][0] + S.homeX[side][3]) * 0.5
        if side == 0 then S.oc = c else S.pc = c end
    end
    local sw = getPropertyFromClass('objects.Note', 'swagWidth')
    if type(sw) == 'number' then S.swag = sw end
    S.ready = true
    return true
end

local function writeStrums()
    local g = 'strumLineNotes'
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x, y = S.tx[side][lane], S.ty[side][lane]
        if S.wx[i] ~= x then qset(1, i, 0, x); S.wx[i] = x end
        if S.wy[i] ~= y then qset(1, i, 1, y); S.wy[i] = y end
        if S.wd[i] ~= S.sdown then setPropertyFromGroup(g, i, 'downScroll', S.sdown); S.wd[i] = S.sdown end
        local sr = not S.noclip
        if S.wsr[i] ~= sr then setPropertyFromGroup(g, i, 'sustainReduce', sr); S.wsr[i] = sr end
    end
end

local function speedNow()
    local sp = getProperty('songSpeed') or scrollSpeed or 1
    local rate = playbackRate or 1
    return sp, (rate ~= 0) and rate or 1
end

local function release()
    local function try(...) pcall(setPropertyFromGroup, ...) end
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        try('strumLineNotes', i, 'x', S.homeX[side][lane])
        try('strumLineNotes', i, 'y', S.y0[i])
        try('strumLineNotes', i, 'downScroll', S.D)
        try('strumLineNotes', i, 'sustainReduce', true)
    end
    local ok, n = pcall(getProperty, 'notes.length')
    if ok and type(n) == 'number' then
        for i = 0, n - 1 do
            local okid, id = pcall(getPropertyFromGroup, 'notes', i, 'ID')
            local info = okid and S.notes[id] or nil
            if info and info.taken then
                try('notes', i, 'copyX', true)
                try('notes', i, 'copyY', true)
                if info.sus then try('notes', i, 'flipY', S.D) end
            end
        end
    end
    if S.flashOn then pcall(setProperty, 'famiFlash.alpha', 0) end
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

local function create()
    if CFG.spawnAhead then setProperty('spawnTime', CFG.spawnAhead) end
    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteIds', {})) == 'table'
    if CFG.flashes then
        makeLuaSprite('famiFlash', nil, 0, 0)
        makeGraphic('famiFlash', screenWidth or 1280, screenHeight or 720, 'FFFFFF')
        setObjectCamera('famiFlash', 'camOther')
        setScrollFactor('famiFlash', 0, 0)
        setProperty('famiFlash.alpha', 0)
        addLuaSprite('famiFlash', true)
        S.flashOn = true
    end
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

local function update(elapsed)
    if not S.ready then
        if getSongPosition() < 0 then return end
        if not initStrums() then return end
    end
    local sp, rate = speedNow()
    local p = getSongPosition() + (elapsed or 0) * 1000 * rate - CFG.timeOffset
    PUT, putN = {}, 0
    advance(p)
    writeStrums()
    if not S.taken and p >= takeAt then S.taken = true end
    if S.taken then placeAll(p, sp, rate) end
    qflush()
    if S.flashOn then
        while S.flashIdx <= #FLASH and p >= FLASH[S.flashIdx] do
            S.flash = 1
            S.flashIdx = S.flashIdx + 1
        end
        S.flash = math.max(0, S.flash - 6 * (elapsed or 0))
        if S.lflash ~= S.flash then setProperty('famiFlash.alpha', S.flash); S.lflash = S.flash end
    end
end

local function hit(membersIndex, must, nd)
    local t = getPropertyFromGroup('notes', membersIndex, 'strumTime')
    if type(t) == 'number' and type(nd) == 'number' then ongood(t - CFG.timeOffset, must, nd) end
end

function onCreatePost()
    if not pcall(create) then fail() end
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    if S.disabled or not S.ready then return end
    pcall(spawn, membersIndex)
end

function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if S.disabled or not S.ready then return end
    pcall(hit, membersIndex, true, noteData)
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if S.disabled or not S.ready then return end
    pcall(hit, membersIndex, false, noteData)
end

function onUpdate(elapsed)
    if S.disabled then return end
    strike('update', pcall(update, elapsed))
end

function galaxySettle()
    fail()
end
