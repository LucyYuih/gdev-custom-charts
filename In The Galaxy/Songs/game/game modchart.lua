local CFG = {
    timeOffset = 0,
    bottomRow  = nil,
    skipOnEasy = true,
    flipSmooth = 0.3,
}

local PH = {
    A0 = 26382.978723404252,
    A1 = 27092.19858156028,
    B0 = 40851.06382978724,
    B1 = 44113.47517730498,
    C0 = 47659.57446808513,
    C1 = 47759.57446808513,
    C2 = 67843.26241134756,
    C3 = 67943.26241134756,
    D0 = 68085.10638297877,
    D2 = 95177.3049645391,
    E0 = 95319.14893617031,
    E2 = 108936.17021276608,
    F0 = 122553.19148936185,
}
local BEAT = 60000 / 141
local P4   = 4 * BEAT
local scanShow = 3 * BEAT
local takeAt = PH.A0 - 2600
local R = {
    finalFrom = 122553,
    scanFrom = 95319, scanTo = 122412,
    accFrom = 44255, accTo = 47517,
    flipFrom = 26382, flipTo = 44114,
    colFrom = 47659, colTo = 67944,
    stepFrom = 68085, stepTo = 96880,
}
local permFinal = {[0] = 2, [1] = 0, [2] = 1, [3] = 3}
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
            for (f in 0...10) out.push(null);
            continue;
        }
        var a = o.animation.curAnim;
        out.push(o.strumTime);
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(o.isSustainNote ? 1 : 0);
        out.push(a == null ? '' : a.name);
        out.push(o.frameHeight);
        out.push(o.height);
        out.push(o.scale.y);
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
local PUTF = {[0] = 'x', [1] = 'y', [6] = 'visible', [11] = 'ID', [12] = 'copyX', [13] = 'copyY'}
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

local INFO = {strumTime = 1, noteData = 2, mustPress = 3, isSustainNote = 4, ['animation.curAnim.name'] = 5,
    frameHeight = 6, height = 7, ['scale.y'] = 8, offsetX = 9, correctionOffset = 10}
local INFOBOOL = {mustPress = true, isSustainNote = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 10} end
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

local fmod = math.fmod
local function rd2(v) return math.floor(v * 100 + 0.5) / 100 end
local S = {
    ready = false, disabled = false, taken = false,
    H = 720,
    U = true, D = false,
    YT = 50, YB = 570, Cy = 310, Hh = 260,
    homeY = 50, farY = 570,
    homeX = {[0] = {}, [1] = {}},
    colX = {},
    tx = {[0] = {}, [1] = {}},
    ty = {[0] = {}, [1] = {}},
    sdown = {},
    wx = {}, wy = {}, wd = {},
    sy = 50, SL = 50, yl = {[0] = 50, 50, 50, 50}, times = 0, phase = 'idle',
    notes = {}, nextId = 0, corrUp = nil, y0 = {},
    swag = 112,
}
local function setStrum(side, lane, x, y)
    if x ~= nil then S.tx[side][lane] = x end
    if y ~= nil then S.ty[side][lane] = y end
end
local function advance(p)
    local hy, fy = S.homeY, S.farY
    local span = fy - hy
    for side = 0, 1 do
        for lane = 0, 3 do
            local hx = S.homeX[side][lane]
            if p >= PH.F0 then
                S.phase = 'final'
                S.SL = hy
                setStrum(side, lane, S.homeX[side][permFinal[lane]], hy)
            elseif p >= PH.E0 then
                S.phase = 'scan'
                local ratio = (p - PH.E2) / P4
                local tm = (ratio > 0) and (math.floor(ratio) + 1) or 0
                if tm > S.times then S.times = tm end
                local fr = fmod(p - PH.E0, P4) / P4
                S.SL = S.U and (-75 + 775 * fr) or (700 - 775 * fr)
                setStrum(side, lane, S.homeX[side][(lane + S.times) % 4], S.SL)
            elseif p >= PH.D0 and p <= PH.D2 then
                S.phase = 'steps'
                S.times = 0
                local k = math.floor((p - PH.D0) / BEAT) % 8
                local fr = fmod(p - PH.D0, BEAT) / BEAT
                local away = hy + span * fr
                local back = fy - span * fr
                local A, B
                if     k == 0 then A, B = away, hy
                elseif k == 1 then A, B = fy,   hy
                elseif k == 2 then A, B = fy,   away
                elseif k == 3 then A, B = fy,   fy
                elseif k == 4 then A, B = back, fy
                elseif k == 5 then A, B = hy,   fy
                elseif k == 6 then A, B = hy,   back
                else               A, B = hy,   hy end
                local y = (lane == 0 or lane == 2) and A or B
                S.yl[lane] = y
                setStrum(side, lane, hx, y)
            elseif p >= PH.C0 and p <= PH.C3 then
                S.phase = 'column'
                S.times = 1
                local C = S.colX[side]
                local x
                if p <= PH.C1 then x = C - (PH.C1 - p) / 100 * (C - hx)
                elseif p >= PH.C2 then x = hx - (PH.C3 - p) / 100 * (hx - C)
                else x = C end
                setStrum(side, lane, x, S.SL)
            elseif p >= PH.B0 and p <= PH.B1 then
                S.phase = 'flipBack'
                local f = (PH.B1 - p) / (PH.B1 - PH.B0)
                S.sy = hy + span * f
                S.SL = S.sy
                setStrum(side, lane, nil, S.sy)
            elseif p >= PH.A1 and p <= PH.B0 then
                S.phase = 'flipped'
                S.sy = fy
                S.SL = fy
                setStrum(side, lane, nil, fy)
            elseif p >= PH.A0 and p <= PH.A1 then
                S.phase = 'flipIn'
                local f = (PH.A1 - p) / (PH.A1 - PH.A0)
                S.sy = fy - span * f
                S.SL = S.sy
                setStrum(side, lane, nil, S.sy)
            else
                S.phase = 'idle'
                if p > PH.B1 then S.sy, S.SL = hy, hy end
                setStrum(side, lane, nil, S.SL)
            end
        end
    end
    for lane = 0, 3 do
        if S.phase == 'scan' then S.sdown[lane] = S.D
        elseif S.phase == 'steps' then S.sdown[lane] = S.yl[lane] > S.Cy
        else S.sdown[lane] = S.SL > S.Cy end
    end
end

local function noteRow(info, p, spd, rate)
    local t = info.t - CFG.timeOffset
    local D = S.D
    local SL = S.SL
    local nd, side = info.nd, info.side
    local d = (p - t) / rate
    local x, y, hidden, sfac
    local blend = 1
    local homeX = S.homeX[side][nd]

    if t > R.finalFrom then
        x = S.tx[side][nd]
        local k = 0.45 * 1.5
        y = D and (SL + d * k) or (SL - d * k)
        sfac = 1.5
    elseif p >= PH.E0 and t >= R.scanFrom and t < R.scanTo then
        local fr = fmod(t - PH.E0, P4) / P4
        y = D and (700 - 775 * fr) or (-75 + 775 * fr)
        local passed = (D and y <= SL) or ((not D) and y >= SL) or t <= p
        if passed then
            x = S.tx[side][nd]
        else
            local sh = (S.times == 0) and 0 or (S.times + 1)
            x = S.homeX[side][(nd + sh) % 4]
        end
        sfac = 1.0
        hidden = (t - p) > scanShow
    elseif t > R.accFrom and t < R.accTo then
        x = homeX
        if 2.7 + (2.7 / 1000) * d > 0 then
            local k = 0.45 * rd2(spd * 1.5)
            local q = 1.35 * 0.45 * d * d / 1000
            y = D and (SL + d * k + q) or (SL - d * k - q)
        else
            y = D and -500 or 1000
        end
    elseif t > R.flipFrom and t < R.flipTo then
        x = homeX
        local f = (S.Cy - S.sy) / S.Hh
        y = S.sy - d * (0.45 * rd2(f * spd))
        hidden = math.abs(y - S.Cy) > math.abs(f) * 360
        if CFG.flipSmooth > 0 then blend = math.min(1, math.abs(f) / CFG.flipSmooth) end
    elseif t > R.colFrom and t < R.colTo then
        x = (S.times == 1) and S.tx[side][nd] or homeX
        local k = 0.45 * rd2(spd)
        y = D and (SL + d * k) or (SL - d * k)
    elseif t >= R.stepFrom and t <= R.stepTo then
        x = homeX
        local yl = S.yl[nd]
        local f = (S.Cy - yl) / S.Hh
        y = yl - d * (0.45 * rd2(f * spd))
        hidden = math.abs(y - S.Cy) > math.abs(f) * 360
        if CFG.flipSmooth > 0 then blend = math.min(1, math.abs(f) / CFG.flipSmooth) end
    else
        x = homeX
        local k = 0.45 * rd2(spd)
        y = D and (SL + d * k) or (SL - d * k)
    end
    if p > t then hidden = false end
    local down
    if p >= PH.E0 and t >= R.scanFrom and t < R.scanTo then down = D
    elseif t >= R.stepFrom and t <= R.stepTo then down = S.yl[nd] > S.Cy
    else down = SL > S.Cy end

    return x, y, hidden or false, down, sfac, blend
end

local function registerNote(i)
    S.nextId = S.nextId + 1
    local get = noteReader(i)
    local sus = (get('isSustainNote') == true)
    local anim = sus and get('animation.curAnim.name') or nil
    local isEnd = false
    if type(anim) == 'string' then isEnd = (anim:sub(-3) == 'end') end
    local info = {
        t    = get('strumTime'),
        must = (get('mustPress') == true),
        nd   = get('noteData'),
        sus  = sus, isEnd = isEnd,
        h    = get('height'),
        fh   = get('frameHeight'),
        sy0  = get('scale.y'),
        offX = get('offsetX') or 0,
        taken = false, curS = nil,
    }
    info.side = info.must and 1 or 0
    info.curH = info.h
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
local function setPieceScale(i, info, sfac, spd)
    local target = info.sy0 * (sfac / spd)
    if info.curS == sfac and info.lastSpd == spd then return end
    setPropertyFromGroup('notes', i, 'scale.y', target)
    local h = info.fh * math.abs(target)
    setPropertyFromGroup('notes', i, 'height', h)
    setPropertyFromGroup('notes', i, 'offset.y', -0.5 * (h - info.fh))
    info.curH, info.curS, info.lastSpd = h, sfac, spd
end

local function placeNote(i, info, p, spd, rate)
    local x, y, hidden, down, sfac, blend = noteRow(info, p, spd, rate)
    if info.sus then
        if sfac and not info.isEnd then setPieceScale(i, info, sfac, spd) end
        if down then
            y = y - (info.curH - S.swag / 2) * blend
        else
            y = y + (S.corrUp or 55) * blend
        end
        if info.flip ~= down then
            setPropertyFromGroup('notes', i, 'flipY', down)
            info.flip = down
        end
    end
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
    S.H = screenHeight or 720
    S.D = (downscroll == true)
    S.U = not S.D
    S.YT = 50
    S.YB = CFG.bottomRow or (S.H - 150)
    S.Cy, S.Hh = (S.YT + S.YB) / 2, (S.YB - S.YT) / 2
    S.homeY = S.U and S.YT or S.YB
    S.farY  = S.U and S.YB or S.YT
    S.sy, S.SL = S.homeY, S.homeY
    for k = 0, 3 do S.yl[k] = S.homeY end
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x0 = getPropertyFromGroup('strumLineNotes', i, 'x')
        S.homeX[side][lane] = x0
        S.tx[side][lane] = x0
        S.ty[side][lane] = getPropertyFromGroup('strumLineNotes', i, 'y')
        S.y0[i] = S.ty[side][lane]
    end
    for side = 0, 1 do S.colX[side] = (S.homeX[side][0] + S.homeX[side][3]) * 0.5 end
    local sw = getPropertyFromClass('objects.Note', 'swagWidth')
    if type(sw) == 'number' then S.swag = sw end
    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteIds', {})) == 'table'
    S.ready = true
    return true
end

local function writeStrums()
    local g = 'strumLineNotes'
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x, y, d = S.tx[side][lane], S.ty[side][lane], S.sdown[lane]
        if d == nil then d = S.D end
        if S.wx[i] ~= x then qset(1, i, 0, x); S.wx[i] = x end
        if S.wy[i] ~= y then qset(1, i, 1, y); S.wy[i] = y end
        if S.wd[i] ~= d then setPropertyFromGroup(g, i, 'downScroll', d); S.wd[i] = d end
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
    end
    local ok, n = pcall(getProperty, 'notes.length')
    if not ok or type(n) ~= 'number' then return end
    for i = 0, n - 1 do
        local okid, id = pcall(getPropertyFromGroup, 'notes', i, 'ID')
        local info = okid and S.notes[id] or nil
        if info and info.taken then
            try('notes', i, 'copyX', true)
            try('notes', i, 'copyY', true)
            if info.sus then
                try('notes', i, 'flipY', S.D)
                if info.curS then
                    try('notes', i, 'scale.y', info.sy0)
                    try('notes', i, 'height', info.h)
                    try('notes', i, 'offset.y', -0.5 * (info.h - info.fh))
                end
            end
            try('notes', i, 'visible', true)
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
        if CFG.skipOnEasy and difficultyName ~= nil and string.lower(tostring(difficultyName)) == 'easy' then
            S.disabled = true
            return
        end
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
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    if S.disabled or not S.ready then return end
    pcall(spawn, membersIndex)
end

function onUpdate(elapsed)
    if S.disabled then return end
    strike('update', pcall(update, elapsed))
end

function galaxySettle()
    fail()
end
