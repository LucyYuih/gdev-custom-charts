local CFG = {
    timeOffset    = 0,
    easyOff       = true,
    bottomRow     = nil,
    spawnAhead    = 5000,
    flash         = true,
    flashStrength = 1.0,
    remapDown     = true,
}

local SHINE = {
    2651.9337016574586, 2983.425414364641, 3314.9171270718234, 3646.4088397790056,
    3977.9005524861877, 4309.39226519337, 4640.883977900552, 4972.375690607734,
    5303.867403314917, 5635.359116022099, 5966.850828729282, 6298.342541436465,
    6629.834254143647, 6961.325966850829, 7292.817679558011, 7624.309392265193,
    7955.801104972376, 8287.29281767956, 8618.784530386742, 8950.276243093924,
    9281.767955801106, 9613.259668508288, 9944.75138121547, 10276.243093922652,
    10607.734806629835, 10939.226519337017, 11270.718232044199, 11602.209944751381,
    11933.701657458563, 12265.193370165745, 12596.685082872928, 12928.17679558011,
    13259.668508287292, 23867.403314917123, 45082.87292817678, 46408.83977900551,
    47734.80662983424, 49060.77348066297, 49723.75690607733, 50386.740331491696,
    51712.707182320424, 53038.67403314915, 54364.64088397788, 55027.624309392246,
    55690.60773480661, 57016.57458563534, 58342.54143646407, 59668.508287292796,
    60331.49171270716, 60662.98342541434, 60994.475138121525, 62320.44198895025,
    63646.40883977898, 64972.37569060771, 65635.35911602208, 65966.85082872926,
    66298.34254143645, 82209.94475138119, 103425.41436464085, 124640.8839779005,
    135248.61878453035, 136574.58563535908, 137900.5524861878, 139226.51933701654,
    139889.5027624309, 140552.48618784526, 141878.453038674, 143204.41988950272,
    144530.38674033145, 145193.37016574582, 145856.35359116018, 147182.3204419889,
    148508.28729281764, 149834.25414364637, 150497.23756906073, 151160.2209944751,
    152486.18784530382, 153812.15469613255, 155138.12154696128, 155801.10497237564,
    156464.08839779, 156795.5801104972, 157127.07182320437, 157458.56353591155,
    157790.05524861874, 158121.54696132592, 158453.0386740331, 158784.53038674028,
    159116.02209944747, 159447.51381215465, 159779.00552486183, 160110.497237569,
    160441.9889502762, 160773.48066298338, 161104.97237569056, 161436.46408839774,
    161767.95580110492, 162099.4475138121, 162430.9392265193, 162762.43093922647,
    163093.92265193365, 163425.41436464083, 163756.90607734802, 164088.3977900552,
    164419.88950276238, 164751.38121546956, 165082.87292817674, 165414.36464088393,
    165745.8563535911, 166077.3480662983, 166408.83977900547, 166740.33149171266,
}

local SHINELIST = {
    45082.87292817678, 46408.83977900551, 47734.80662983424, 49060.77348066297,
    49723.75690607733, 50386.740331491696, 51712.707182320424, 53038.67403314915,
    54364.64088397788, 55027.624309392246, 55690.60773480661, 57016.57458563534,
    58342.54143646407, 59668.508287292796, 60331.49171270716, 60662.98342541434,
    60994.475138121525, 62320.44198895025, 63646.40883977898, 64972.37569060771,
    65635.35911602208, 65966.85082872926, 135248.61878453035, 136574.58563535908,
    137900.5524861878, 139226.51933701654, 139889.5027624309, 140552.48618784526,
    141878.453038674, 143204.41988950272, 144530.38674033145, 145193.37016574582,
    145856.35359116018, 147182.3204419889, 148508.28729281764, 149834.25414364637,
    150497.23756906073, 151160.2209944751, 152486.18784530382, 153812.15469613255,
    155138.12154696128, 155801.10497237564,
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
            for (f in 0...8) out.push(null);
            continue;
        }
        out.push(o.strumTime);
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(o.isSustainNote ? 1 : 0);
        out.push(o.height);
        out.push(o.multAlpha);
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
            else if (c == 3) o.alpha = v;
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
local PUTF = {[0] = 'x', [1] = 'y', [3] = 'alpha', [6] = 'visible', [11] = 'ID', [12] = 'copyX', [13] = 'copyY'}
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

local INFO = {strumTime = 1, noteData = 2, mustPress = 3, isSustainNote = 4, height = 5, multAlpha = 6, offsetX = 7,
    correctionOffset = 8}
local INFOBOOL = {mustPress = true, isSustainNote = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 8} end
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

local function copy4(t) return {[0] = t[0], t[1], t[2], t[3]} end

local S = {
    ready = false, disabled = false, paused = false,
    H = 720, D = false,
    YT = 50, YB = 570, home = 50,
    swag = 112,
    STD = {[0] = {}, [1] = {}},
    DIAMOND = {[0] = {}, [1] = {}},
    YDIAMOND = {},
    MID = {[0] = 0, [1] = 0},
    xlist = {}, pxlist = {}, ylist = {},
    tx = {[0] = {}, [1] = {}}, ty = {[0] = {}, [1] = {}},
    wx = {}, wy = {}, y0 = {}, x0 = {},
    sl = 50,
    idx = 0,
    notes = {}, nextId = 0, corrUp = nil,
    shineN = 0, flashA = 0, la = nil,
    dt = 1 / 60, p = 0, remapFail = false,
}

local function countShine(v)
    local n = 0
    for i = 1, #SHINELIST do
        if v >= SHINELIST[i] then n = n + 1 else break end
    end
    return n
end
local function stepStrums(p)
    local D = S.D
    local row = D and S.YB or S.YT
    local branch = nil
    if (p >= 2651.9337016574586 and p < 13259.668508287292) or (p >= 156464.08839779 and p < 166740.33149171266) then
        branch = 'A'
    elseif p >= 13259.668508287292 and p < 23784.530386740327 then
        branch = 'B'
    elseif (p > 45082 and p < 55525) or (p > 55690.60773480661 and p < 66215.46961325964) or (p > 135248 and p < 156382) then
        branch = 'C'
    elseif (p >= 23867.403314917123 and p < 44999.999999999985) or (p >= 103425.41436464085 and p < 124558.01104972372) then
        branch = 'D'
    elseif p >= 66298.34254143645 and p < 71436.46408839777 then
        branch = 'E'
    elseif p >= 82209.94475138119 and p < 103337.0165745856 then
        branch = 'F'
    elseif p >= 124640.8839779005 and p < 135165.74585635355 then
        branch = 'G'
    end
    if branch == nil then return end

    if branch == 'A' then
        S.xlist, S.pxlist, S.ylist = copy4(S.DIAMOND[0]), copy4(S.DIAMOND[1]), copy4(S.YDIAMOND)
    elseif branch == 'B' then
        S.xlist, S.pxlist = copy4(S.STD[0]), copy4(S.STD[1])
        S.ylist = {[0] = row, row, row, row}
    elseif branch == 'C' or branch == 'E' then
        S.xlist, S.pxlist = copy4(S.STD[0]), copy4(S.STD[1])
    end

    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x, y = S.tx[side][lane], S.ty[side][lane]
        local xl = (side == 1) and S.pxlist or S.xlist
        if branch == 'A' or branch == 'B' then
            x, y = xl[lane], S.ylist[lane]
        elseif branch == 'C' then
            x = xl[lane]
            if S.idx % 2 == 1 then y = S.YT else y = S.YB end
        elseif branch == 'D' then
            y = 300
        elseif branch == 'E' then
            x = xl[lane]
            y = row
        elseif branch == 'F' then
            local T0, C = 82209.94475138119, 83535.91160220992 - 82209.94475138119
            if I((p - T0) / C) % 2 == 0 then
                y = -75 + 775 * (fmod(p - T0, C) / C)
            else
                y = 700 - 775 * (fmod(p - T0, C) / C)
            end
            S.sl = y
        elseif branch == 'G' then
            local ph = (((p - 124640.8839779005) / 1325.96685083 + (-0.5 + lane / 3)) * 3.1415926535)
            xl[lane] = fastSin(ph) * (S.swag * 1.5) + S.MID[side]
            x = xl[lane]
            y = row
            S.sl = y
        end
        S.tx[side][lane], S.ty[side][lane] = x, y
    end
end

local function noteRow(info, p, spd, rate)
    local t = info.t
    local nd = info.nd
    local D = S.D
    local d = (p - t) / rate
    local sp2 = rd2(spd)
    local k = 0.45 * sp2
    local x, y = S.STD[info.side][nd]
    local a = 1
    if (t > 2652 and t < 12929) or (t > 156465 and t < 166741) then
        x = (info.must and S.pxlist or S.xlist)[nd]
        y = S.ylist[nd]
        if p > t then a = 0 end
    elseif t > 23867 and t < 34393 then
        if nd % 2 == 0 then y = 300 + d * k else y = 300 - d * k end
    elseif t > 34475 and t < 45000 then
        if nd % 2 == 1 then y = 300 + d * k else y = 300 - d * k end
    elseif t > 103425 and t < 135166 and p < 124640.8839779005 then
        if nd == 2 or nd == 1 then y = 300 + d * k else y = 300 - d * k end
    elseif t > 13259 and t < 23785 then
        if D then y = S.sl + d * k else y = S.sl - d * k end
        local r = t - p
        if r < 100 then a = 0 elseif r < 500 then a = (r - 100) / 400 end
    elseif (t > 45082 and t < 66216) or (t > 135248 and t < 156465) then
        local ks = 0.25 * sp2
        if S.idx % 2 == 1 then y = S.YT - d * ks else y = S.YB + d * ks end
    elseif t > 66298 and t < 82045 then
        local q = 66298.34254143645 + math.floor((p - 66298.34254143645) / 165.745856354 + 0.5) * 165.745856354
        local dq = (q - t) / rate
        local k3 = 0.3 * sp2
        if D then y = S.sl + dq * k3 else y = S.sl - dq * k3 end
    elseif t > 82209 and t < 103338 then
        local T0, C = 82209.94475138119, 83535.91160220992 - 82209.94475138119
        local ci = I((t - T0) / C)
        local fr = fmod(t - T0, C) / C
        if ci % 2 == 0 then y = -75 + 775 * fr else y = 700 - 775 * fr end
        if ci == I((p - T0) / C) then a = 1 else a = 0.7 end
    elseif t >= 124640 and t < 135166 and p >= 124640.8839779005 then
        x = (info.must and S.pxlist or S.xlist)[nd]
        local k9 = 0.45 * rd2(0.75 * spd)
        if D then y = S.sl + d * k9 else y = S.sl - d * k9 end
    elseif t >= 167071 then
        x = S.MID[info.side]
        if D then y = (300 - S.swag) + d * k else y = (300 + S.swag) - d * k end
    else
        if D then y = S.sl + d * k else y = S.sl - d * k end
    end

    local hidden = false
    if p <= t then
        local ny = info.y or y
        local h = info.h
        local H = S.H
        if (t > 2652 and t < 12929) or (t > 156465 and t < 166741) then
            hidden = (t - p) > 331.4917127071824
        elseif t > 13259 and t < 23785 then
            hidden = (ny > H) or p < 13259.668508287292
        elseif t > 23867 and t < 45000 then
            hidden = (ny < -h) or (ny > H) or p < 23867.403314917123
        elseif (t > 45082 and t < 66216) or (t > 135248 and t < 145856) then
            local e = (info.shIdx >= 1) and SHINELIST[info.shIdx] or nil
            if t > 135248 then
                hidden = (e ~= nil and p < e) or p < 135248
            else
                hidden = (e ~= nil and p < e) or p < 45082
            end
        elseif t > 145856 and t < 156465 then
            hidden = (ny < -h) or (ny > H)
        elseif t > 66298 and t < 82045 then
            hidden = (ny > H) or p < 66298.34254143645
        elseif t > 82209 and t < 103338 then
            hidden = ((t - p) > (83204.41988950274 - 82209.94475138119)) or p < 82209.94475138119
        elseif t > 103425 and t < 135166 and p < 124640.8839779005 then
            hidden = (ny < -h) or (ny > H) or p < 103425.41436464085
        else
            if D then hidden = ny < -h else hidden = ny > H end
        end
    end
    return x, y, a, hidden
end

local function registerNote(i)
    S.nextId = S.nextId + 1
    local get = noteReader(i)
    local sus = (get('isSustainNote') == true)
    local info = {
        t    = get('strumTime') - CFG.timeOffset,
        must = (get('mustPress') == true),
        nd   = get('noteData'),
        sus  = sus,
        h    = get('height'),
        offX = get('offsetX') or 0,
        base = get('multAlpha'),
        taken = false, aTaken = false,
    }
    if type(info.base) ~= 'number' then info.base = sus and 0.6 or 1 end
    info.side = info.must and 1 or 0
    local n = 0
    for j = 1, #SHINELIST do
        if info.t - 331 >= SHINELIST[j] then n = n + 1 else break end
    end
    info.shIdx = n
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

local function remapNote(i, info)
    info.remapped = true
    local cur = getPropertyFromGroup('notes', i, 'animation.curAnim.name')
    local anim = 'greenScroll'
    if info.sus then anim = 'greenhold' end
    if type(cur) == 'string' and string.sub(cur, -3) == 'end' then anim = 'greenholdend' end
    local ok = pcall(callMethod, 'notes.members[' .. i .. '].animation.play', {anim, true})
    if not ok then
        S.remapFail = true
        return
    end
    pcall(function()
        for index, ch in ipairs({'r', 'g', 'b'}) do
            local c = getPropertyFromGroup('strumLineNotes', info.side * 4 + 2, 'rgbShader.' .. ch)
            if c ~= nil then setPropertyFromGroup('notes', i, 'rgbShader.' .. ch, c) end
        end
    end)
    setPropertyFromGroup('notes', i, 'noteData', 2)
    info.nd = 2
end

local function placeNote(i, info, p, spd, rate)
    local x, y, a, hidden = noteRow(info, p, spd, rate)
    info.hidden = hidden
    info.y = y
    if S.D and CFG.remapDown and not S.remapFail and info.nd == 1 and info.t >= 167071 and not info.remapped then
        remapNote(i, info)
    end
    if info.sus then
        if S.D then
            y = y - (info.h - S.swag / 2)
        else
            y = y + (S.corrUp or 55)
        end
    end
    x = x + info.offX
    if info.lx ~= x then qset(0, i, 0, x); info.lx = x end
    if info.ly ~= y then qset(0, i, 1, y); info.ly = y end
    local vis = not hidden
    if info.lv ~= vis then qset(0, i, 6, vis); info.lv = vis end
    if a ~= 1 and not info.aTaken then
        setPropertyFromGroup('notes', i, 'copyAlpha', false)
        info.aTaken = true
    end
    if info.aTaken then
        local al = a * info.base
        if info.la ~= al then qset(0, i, 3, al); info.la = al end
    end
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
    S.YT = 50
    S.YB = CFG.bottomRow or (S.H - 150)
    local sw = getPropertyFromClass('objects.Note', 'swagWidth')
    if type(sw) == 'number' then S.swag = sw end
    for i = 0, 7 do
        local side, lane = (i < 4) and 0 or 1, i % 4
        local x0 = getPropertyFromGroup('strumLineNotes', i, 'x')
        local y0 = getPropertyFromGroup('strumLineNotes', i, 'y')
        S.STD[side][lane] = x0
        S.tx[side][lane] = x0
        S.ty[side][lane] = y0
        S.x0[i], S.y0[i] = x0, y0
    end
    S.home = S.y0[0]
    S.sl = S.home
    local half = S.swag / 2
    for side = 0, 1 do
        local h = S.STD[side]
        S.DIAMOND[side] = {[0] = h[0] + half, h[1] + half, h[2] - half, h[3] - half}
        S.MID[side] = (h[1] + h[2]) / 2
    end
    S.YDIAMOND = {[0] = 300, 300 + S.swag, 300 - S.swag, 300}
    S.xlist, S.pxlist = copy4(S.STD[0]), copy4(S.STD[1])
    local row = S.D and S.YB or S.YT
    S.ylist = {[0] = row, row, row, row}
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

local function updateFlash(p)
    if not CFG.flash then return end
    if S.shineN < #SHINE and p >= SHINE[S.shineN + 1] then
        S.flashA = 1
        S.shineN = S.shineN + 1
    end
    if S.flashA > 0 then S.flashA = math.max(0, S.flashA - 0.1 * S.dt * 60) end
    local a = S.flashA * (CFG.flashStrength or 1)
    if S.la ~= a then setProperty('kastiFlash.alpha', a); S.la = a end
end

local function release()
    local function try(...) pcall(setPropertyFromGroup, ...) end
    pcall(setProperty, 'kastiFlash.alpha', 0)
    for i = 0, 7 do
        try('strumLineNotes', i, 'x', S.x0[i])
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
                if info.aTaken then try('notes', i, 'copyAlpha', true) end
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
    if CFG.flash then
        makeLuaSprite('kastiFlash', nil, 0, 0)
        makeGraphic('kastiFlash', screenWidth or 1280, screenHeight or 720, 'FFFFFF')
        setObjectCamera('kastiFlash', 'other')
        setScrollFactor('kastiFlash', 0, 0)
        setProperty('kastiFlash.alpha', 0)
        addLuaSprite('kastiFlash', true)
    end
end

local function spawn(membersIndex)
    local info = registerNote(membersIndex)
    takeNote(membersIndex, info)
    local sp, rate = speedNow()
    placeNote(membersIndex, info, S.p, sp, rate)
    qflush()
end

local function update(elapsed)
    if S.paused then return end
    if not S.ready then
        if getSongPosition() < 0 then return end
        if not initStrums() then return end
    end
    S.dt = elapsed or (1 / 60)
    local sp, rate = speedNow()
    local p = getSongPosition() + (elapsed or 0) * 1000 * rate - CFG.timeOffset
    S.p = p
    S.idx = countShine(p)
    PUT, putN = {}, 0
    placeAll(p, sp, rate)
    stepStrums(p)
    writeStrums()
    qflush()
    updateFlash(p)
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

function onPause()
    if S.disabled then return end
    S.paused = true
    S.flashA = 0
    pcall(setProperty, 'kastiFlash.alpha', 0)
    S.la = 0
end

function onResume()
    S.paused = false
end

function onGameOver()
    if S.disabled or not S.ready then return end
    S.flashA = 0
    pcall(setProperty, 'kastiFlash.alpha', 0)
    S.la = 0
end

function onEndSong()
    if S.disabled or not S.ready then return end
    S.flashA = 0
    pcall(setProperty, 'kastiFlash.alpha', 0)
    S.la = 0
end

function galaxySettle()
    fail()
end
