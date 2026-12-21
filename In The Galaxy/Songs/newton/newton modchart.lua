local CFG = {
    bpm        = nil,
    beatOffset = 0,
    mode       = 'auto',
    enable3D   = true,
    skipOnEasy = false,
}

local PH = {
    shuffleEnd    = 14,
    convergeFrom  = 15,
    compassStart  = 16,
    oppSpread     = {30, 31},
    plySpread     = {32, 34},
    tilt          = {inStart = 32, inEnd = 34, outStart = 48, outEnd = 48.2},
    wave          = {64, 80},
    flip          = {80, 112},
    flipOppAlways = 96,
    blink         = {112, 144},
    bounceStart   = 144,
    bounceIn      = 0.25,
    bobStart      = 176,
    bobEnd        = 208,
    cameraStart   = 208,
    cameraEnd     = 210,
}

local SPIN      = {[0] = 810, [1] = 900, [2] = 720, [3] = 630}
local SPREAD    = {[0] = -90, [1] = 0,   [2] = 180, [3] = 90}
local SHOW      = {[0] = 2,   [1] = 3,   [2] = 1,   [3] = 0}
local dirDeg   = {[0] = 270, [1] = 180, [2] = 0,    [3] = 90}
local waveAmp  = 127
local bobAmp   = 20
local tiltDeg  = -15
local bounceZ  = 97.3
local Z0, FOCAL, WORLD = 200 / 0.7, 200, 0.7
local pxPerMs = 0.45
local marginL, marginR, marginB = 240, 240, 150
local marginT = downscroll and 900 or 150

local atan2 = math.atan2 or function(y, x) return math.atan(y, x) end

local function clamp(v, lo, hi)
    if v < lo then return lo elseif v > hi then return hi end
    return v
end

local function lerp(a, b, t) return a + (b - a) * t end

local function ease(t)
    if t <= 0 then return 0 elseif t >= 1 then return 1 end
    return (1 - math.cos(t * math.pi)) * 0.5
end

local S = {
    ready = false, disabled = false,
    mode = 'lua',
    W = 1280, H = 720,
    beatMs = 60000 / 136,
    strum = {},
    laneX = {[0] = {}, [1] = {}},
    center = {},
    notes = {}, nextId = 0,
    scaleDirty = false, overrides = 0,
    filterOn = false, shaderFrames = 0, shaderChecked = false, hxFails = 0, warmLeft = 0,
}

local permCache = {}
local function permFor(k)
    if k < 0 then return {0, 1, 2, 3} end
    if permCache[k] then return permCache[k] end
    local prev = permFor(k - 1)
    local p
    local tries = 0
    repeat
        local s = k * 131 + tries * 17 + 7
        local function rnd() s = (s * 9301 + 49297) % 233280; return s / 233280 end
        p = {0, 1, 2, 3}
        for i = 4, 2, -1 do
            local j = math.floor(rnd() * i) + 1
            p[i], p[j] = p[j], p[i]
        end
        tries = tries + 1
        local same = true
        for i = 1, 4 do if p[i] ~= prev[i] then same = false end end
    until (not same) or tries > 30
    permCache[k] = p
    return p
end

local function tiltAmount(b)
    local T = PH.tilt
    if b < T.inStart or b >= T.outEnd then return 0 end
    if b < T.inEnd then return ease((b - T.inStart) / (T.inEnd - T.inStart)) end
    if b < T.outStart then return 1 end
    return ease((T.outEnd - b) / (T.outEnd - T.outStart))
end

local function bounceTilt(b)
    if b < PH.bounceStart then return 0 end
    if b < PH.bounceStart + PH.bounceIn then
        return ease((b - PH.bounceStart) / PH.bounceIn)
    end
    if b >= PH.cameraStart then return 1 + 0.5 * math.sin(math.pi * b / 4) end
    return 1
end

local function camera(b)
    if b >= PH.cameraEnd then return S.H * 0.5, 400 end
    if b > PH.cameraStart then
        local t = (b - PH.cameraStart) / (PH.cameraEnd - PH.cameraStart)
        return S.H - t * (S.H * 0.5), lerp(Z0, 400, t)
    end
    return S.H, Z0
end

local function project(x, y, z, A, pivY)
    local cx, cy = S.W * 0.5, S.H * 0.5
    local a = math.rad(A)
    local ca, sa = math.cos(a), math.sin(a)
    local wx = (x - cx) / WORLD + cx
    local wy = (y - cy) / WORLD + cy
    local gapy = pivY - wy
    local gapz = Z0 - z
    local ny = pivY - ca * gapy + sa * gapz
    local nz = Z0 - sa * gapy - ca * gapz
    if nz < 10 then return nil end
    return cx + (wx - cx) / nz * FOCAL, cy + (ny - cy) / nz * FOCAL, nz
end

local function unproject(sx, sy, z, A, pivY)
    local cx, cy = S.W * 0.5, S.H * 0.5
    local a = math.rad(A)
    local ca, sa = math.cos(a), math.sin(a)
    local gapz = Z0 - z
    local u = (sy - cy) / FOCAL
    local den = ca - u * sa
    if math.abs(den) < 0.0001 then return nil end
    local gapy = ((pivY - cy) + sa * gapz + u * (ca * gapz - Z0)) / den
    local nz = Z0 - sa * gapy - ca * gapz
    if nz <= 1 then return nil end
    local nx = cx + (sx - cx) * nz / FOCAL
    local wy = pivY - gapy
    return cx + (nx - cx) * WORLD, cy + (wy - cy) * WORLD
end

local function projectSprite(cx, cy, w, h, z, A, pivY)
    local x0, midY, n0 = project(cx, cy, z, A, pivY)
    local y1 = select(2, project(cx, cy - h * 0.5, z, A, pivY))
    local y2 = select(2, project(cx, cy + h * 0.5, z, A, pivY))
    if not (x0 and n0 and y1 and y2) then return nil end
    return x0, (y1 + y2) * 0.5, Z0 / n0, math.abs(y2 - y1) / h
end

local function strumProjection(b)
    if b >= PH.bounceStart then
        local pv, mz = camera(b)
        return true, tiltDeg * bounceTilt(b), pv, mz
    end
    local t = tiltAmount(b)
    if t > 0 then return true, tiltDeg * t, S.H, Z0 end
    return false
end

local function planeParams(b)
    local on, A, pv, mz = strumProjection(b)
    if on then return A, pv, mz end
    return 0, S.H, Z0
end

local function waveOff(t)
    if t <= PH.wave[1] or t >= PH.wave[2] then return 0 end
    return waveAmp * (1 - math.cos(math.pi * (t - PH.wave[1])))
end

local function compassAngle(f)
    if f <= 0.5 then return 0 elseif f >= 0.7 then return 90 end
    return lerp(0, 90, (f - 0.5) / 0.2)
end

local function flatStrum(st, b)
    local side, lane = st.side, st.lane
    local dx, dy = st.x0, st.y0
    local x, y, ang, al = dx, dy, 0, 1

    if b < PH.compassStart then
        if b < PH.shuffleEnd then
            local k = math.floor(b)
            local t = clamp((b - k) / 0.2, 0, 1)
            local new = permFor(k)[lane + 1]
            local old = permFor(k - 1)[lane + 1]
            x = lerp(S.laneX[side][old], S.laneX[side][new], t)
        else
            x = S.laneX[side][permFor(PH.shuffleEnd - 1)[lane + 1]]
            ang = lerp(0, SPIN[lane], (b - PH.shuffleEnd) / (PH.compassStart - PH.shuffleEnd))
            if b >= PH.convergeFrom then
                x = lerp(x, S.center[side], (b - PH.convergeFrom) / (PH.compassStart - PH.convergeFrom))
            end
        end
        return x, y, ang, al
    end

    local spA = (side == 0) and PH.oppSpread[1] or PH.plySpread[1]
    local spB = (side == 0) and PH.oppSpread[2] or PH.plySpread[2]

    if b < spA then
        local k = math.floor(b)
        return S.center[side], y, compassAngle(b - k), (lane == SHOW[k % 4]) and 1 or 0
    elseif b < spB then
        local t = (b - spA) / (spB - spA)
        return lerp(S.center[side], dx, t), y, (side == 0) and SPREAD[lane] * (1 - t) or 0, 1
    end

    if side == 0 then x = dx + waveOff(b) end

    if b >= PH.flip[1] and b < PH.flip[2] then
        local flipped = (math.floor(b * 4) % 2 == 0)
        local inWin = (b % 16 < 8) and (b % 4 >= 0.5) and (b % 4 < 2)
        local always = (side == 0) and (b >= PH.flipOppAlways)
        if flipped and (inWin or always) then x = S.laneX[side][3 - lane] end
    end

    if b >= PH.bobStart + 0.5 * lane and b < PH.bobEnd + 0.5 * lane then
        y = dy - math.sin(math.pi * (b - 0.5 * lane)) * bobAmp
    end
    return x, y, ang, al
end

local HX = [==[
var nwtCam = null;
var nwtShader = null;
var nwtFilter = null;
var nwtOn = false;
var nwtFailed = '';

function nwtRollback() {
    try {
        if (nwtOn) game.noteGroup.cameras = [game.camHUD];
    } catch (e:Dynamic) {}
    try {
        for (sp in game.grpNoteSplashes.members) {
            if (sp != null && sp.config != null) sp.scale.set(sp.config.scale, sp.config.scale);
        }
    } catch (e:Dynamic) {}
    try {
        if (nwtCam != null && FlxG.cameras.list.indexOf(nwtCam) >= 0) FlxG.cameras.remove(nwtCam, true);
        if (FlxG.cameras.list.indexOf(game.camOther) < 0) FlxG.cameras.add(game.camOther, false);
    } catch (e:Dynamic) {}
    nwtOn = false;
    nwtCam = null;
    nwtFilter = null;
    nwtShader = null;
}

function nwtSetup(w, h, ml, mt, mr, mb) {
    try {
        nwtShader = game.createRuntimeShader('newton tilt');
        if (nwtShader == null) return false;
        if (!game.runtimeShaders.exists('newton tilt')) return false;
        nwtShader.setFloatArray('uSize', [w + ml + mr, h + mt + mb]);
        nwtShader.setFloatArray('uGame', [w, h]);
        nwtShader.setFloatArray('uMargin', [ml, mt]);
        nwtShader.setFloat('uAngle', 0.0);
        nwtShader.setFloat('uPivotY', h);
        nwtShader.setFloat('uPlaneZ', 285.7142857142857);
        nwtShader.setFloat('uZoom', 1.0);
        if (nwtShader.getFloatArray('uSize') == null || nwtShader.getFloatArray('uGame') == null
            || nwtShader.getFloatArray('uMargin') == null || nwtShader.getFloat('uAngle') == null
            || nwtShader.getFloat('uPivotY') == null || nwtShader.getFloat('uPlaneZ') == null
            || nwtShader.getFloat('uZoom') == null) {
            nwtRollback();
            return false;
        }
        try {
            nwtShader.onError = function(err) {
                nwtFailed = 'error';
            };
        } catch (e:Dynamic) {}
        nwtFilter = new ShaderFilter(nwtShader);
        nwtCam = new FlxCamera(-Std.int(ml), -Std.int(mt), Std.int(w + ml + mr), Std.int(h + mt + mb));
        nwtCam.scroll.set(-ml, -mt);
        nwtCam.bgColor = 0;
        nwtCam.filters = [nwtFilter];
        nwtCam.visible = false;
        FlxG.cameras.remove(game.camOther, false);
        FlxG.cameras.add(nwtCam, false);
        FlxG.cameras.add(game.camOther, false);
        nwtOn = false;
        return true;
    } catch (e:Dynamic) {
        nwtRollback();
        return false;
    }
}

function nwtFrame(active, angle, pivotY, planeZ) {
    if (nwtFailed != '') return false;
    var on = (active > 0.5);
    if (on != nwtOn) {
        nwtOn = on;
        game.noteGroup.cameras = [on ? nwtCam : game.camHUD];
    }
    if (on) {
        var hud = game.camHUD;
        nwtCam.visible = hud.visible;
        nwtCam.alpha = hud.alpha;
        nwtShader.setFloat('uZoom', hud.zoom);
        nwtShader.setFloat('uAngle', angle);
        nwtShader.setFloat('uPivotY', pivotY);
        nwtShader.setFloat('uPlaneZ', planeZ);
    } else {
        nwtCam.visible = false;
    }
    return true;
}

function nwtWarm(show) {
    if (nwtCam != null && !nwtOn) nwtCam.visible = show;
    return true;
}

function nwtError() {
    return nwtFailed;
}

function nwtCheck() {
    if (nwtFailed != '') return false;
    try {
        return nwtShader.glProgram != null;
    } catch (e:Dynamic) {
        return true;
    }
}

function nwtRelease() {
    nwtRollback();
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

function gxNoteGeo() {
    var out = [];
    for (o in game.notes.members) {
        if (o == null) {
            out.push(-1);
            for (k in 0...6) out.push(0);
            continue;
        }
        out.push(o.ID);
        out.push(o.tooLate ? 1 : 0);
        out.push(o.x);
        out.push(o.y);
        out.push(o.height);
        out.push(o.scale.x);
        out.push(o.scale.y);
    }
    return out;
}

function gxNoteInfo(idx) {
    var out = [];
    var m = game.notes.members;
    for (k in idx) {
        var o = m[Std.int(k)];
        if (o == null) {
            for (f in 0...12) out.push(null);
            continue;
        }
        var a = o.animation.curAnim;
        out.push(o.strumTime);
        out.push(o.noteData);
        out.push(o.mustPress ? 1 : 0);
        out.push(o.isSustainNote ? 1 : 0);
        out.push(a == null ? '' : a.name);
        out.push(o.width);
        out.push(o.height);
        out.push(o.scale.x);
        out.push(o.scale.y);
        out.push(o.multAlpha);
        out.push(o.offsetX);
        out.push(o.copyAngle ? 1 : 0);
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
            else if (c == 17) o.scrollFactor.x = v;
            else if (c == 18) o.scrollFactor.y = v;
        }
        k += 4;
    }
    return true;
}
]==]

local HXOK = false
local GEO = nil
local GEOF = {ID = 1, tooLate = 2, x = 3, y = 4, height = 5, ['scale.x'] = 6, ['scale.y'] = 7}
local PUT, putN = {}, 0
local PUTF = {[0] = 'x', [1] = 'y', [2] = 'angle', [3] = 'alpha', [4] = 'scale.x', [5] = 'scale.y', [11] = 'ID',
    [17] = 'scrollFactor.x', [18] = 'scrollFactor.y'}
local PUTG = {[0] = 'notes', 'strumLineNotes'}

local function readGeo()
    GEO = HXOK and runHaxeFunction('gxNoteGeo', {}) or nil
    if type(GEO) ~= 'table' then GEO = nil end
end

local function geoCount()
    if GEO then return #GEO / 7 end
    return getProperty('notes.length') or 0
end

local function geo(i, name)
    local v
    if GEO then
        v = GEO[7 * i + GEOF[name]]
        if name == 'tooLate' then return v == 1 end
        return v
    end
    v = getPropertyFromGroup('notes', i, name)
    if name == 'tooLate' then return v == true end
    return v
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
    width = 6, height = 7, ['scale.x'] = 8, ['scale.y'] = 9, multAlpha = 10, offsetX = 11, copyAngle = 12}
local INFOBOOL = {mustPress = true, isSustainNote = true, copyAngle = true}
local infoCache = {}

local function prefetchInfo(list)
    infoCache = {}
    if not HXOK or #list == 0 then return end
    local t = runHaxeFunction('gxNoteInfo', {list})
    if type(t) ~= 'table' then return end
    for j, i in ipairs(list) do infoCache[i] = {t, (j - 1) * 12} end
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

local function hxError()
    local r = runHaxeFunction('nwtError')
    return type(r) == 'string' and r ~= ''
end

local function resetScroll(g, i)
    qset(g, i, 17, 1)
    qset(g, i, 18, 1)
end

local function initShaderMode()
    if CFG.mode == 'lua' then return false end
    if shadersEnabled == false then return false end
    local r = runHaxeFunction('nwtSetup', {S.W + 0.0, S.H + 0.0, marginL + 0.0, marginT + 0.0, marginR + 0.0, marginB + 0.0})
    if r ~= true then return false end
    PUT, putN = {}, 0
    for i = 0, 7 do resetScroll(1, i) end
    readGeo()
    for i = 0, geoCount() - 1 do resetScroll(0, i) end
    qflush()
    return true
end

local function fallbackToLua()
    if S.mode == 'lua' then return end
    S.mode = 'lua'
    S.filterOn = false
    pcall(runHaxeFunction, 'nwtRelease')
end

local function pxPerBeat()
    local sp = getProperty('songSpeed') or scrollSpeed or 1
    local rate = playbackRate or 1
    return pxPerMs * (sp / rate) * S.beatMs
end

local function targetAlpha(side)
    if side == 1 then return 1 end
    if getPropertyFromClass('backend.ClientPrefs', 'data.opponentStrums') == false then return 0 end
    if middlescroll then return 0.35 end
    return 1
end

local function initStrums()
    local n = getProperty('strumLineNotes.length')
    if n == nil or n < 8 then return false end

    S.W, S.H = screenWidth or 1280, screenHeight or 720
    S.beatMs = 60000 / (CFG.bpm or bpm or 136)

    for i = 0, 7 do
        local g = 'strumLineNotes'
        local st = {
            side = (i < 4) and 0 or 1, lane = i % 4,
            x0 = getPropertyFromGroup(g, i, 'x'),
            y0 = getPropertyFromGroup(g, i, 'y'),
            w  = getPropertyFromGroup(g, i, 'width'),
            h  = getPropertyFromGroup(g, i, 'height'),
            sx = getPropertyFromGroup(g, i, 'scale.x'),
            sy = getPropertyFromGroup(g, i, 'scale.y'),
            a0 = targetAlpha((i < 4) and 0 or 1),
        }
        st.fx, st.fy = st.x0, st.y0
        st.projected = false
        S.strum[i] = st
    end
    for side = 0, 1 do
        for lane = 0, 3 do S.laneX[side][lane] = S.strum[side * 4 + lane].x0 end
        S.center[side] = (S.laneX[side][0] + S.laneX[side][3]) * 0.5
    end

    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteGeo', {})) == 'table'
    if CFG.enable3D and initShaderMode() then S.mode = 'shader' else S.mode = 'lua' end
    S.ready = true
    if S.mode == 'shader' then
        S.warmLeft = 6
        runHaxeFunction('nwtWarm', {true})
    end
    return true
end

local function registerNote(i)
    S.nextId = S.nextId + 1
    local get = noteReader(i)
    local sus = (get('isSustainNote') == true)
    local ma = get('multAlpha')
    if type(ma) ~= 'number' then ma = sus and 0.6 or 1 end
    local ca = get('copyAngle')
    local anim = get('animation.curAnim.name')
    local info = {
        isEnd = sus and type(anim) == 'string' and string.sub(anim, -3) == 'end',
        t    = get('strumTime'),
        must = (get('mustPress') == true),
        nd   = get('noteData'),
        sus  = sus,
        w    = get('width'),
        h    = get('height'),
        sx   = get('scale.x'),
        sy   = get('scale.y'),
        offX = get('offsetX') or 0,
        ma   = ma,
        copyAngle0 = (ca ~= false),
        angSet = false, alSet = false, scaled = false,
    }
    qset(0, i, 11, S.nextId)
    S.notes[S.nextId] = info
    return info
end

local function restoreNoteScales()
    readGeo()
    for i = 0, geoCount() - 1 do
        local info = S.notes[geo(i, 'ID')]
        if info and info.scaled then
            local cx = geo(i, 'scale.x')
            local cy = geo(i, 'scale.y')
            if math.abs(cx - info.wsx) < 1e-9 and math.abs(cy - info.wsy) < 1e-9 then
                qset(0, i, 4, info.sx)
                qset(0, i, 5, info.sy)
            else
                info.sx, info.sy = cx, cy
            end
            info.scaled = false
        end
    end
    S.scaleDirty = false
end

local function setNoteAngle(i, info, ang)
    if ang ~= nil then
        if not info.angSet then
            setPropertyFromGroup('notes', i, 'copyAngle', false)
            info.angSet = true
            info.lastAng = nil
        end
        if info.lastAng ~= ang then
            qset(0, i, 2, ang)
            info.lastAng = ang
        end
    elseif info.angSet then
        setPropertyFromGroup('notes', i, 'copyAngle', info.copyAngle0)
        if not info.copyAngle0 then qset(0, i, 2, 0) end
        info.angSet = false
        info.lastAng = nil
    end
end

local function setNoteAlpha(i, info, al)
    if al ~= nil then
        if not info.alSet then
            setPropertyFromGroup('notes', i, 'copyAlpha', false)
            info.alSet = true
            info.lastAl = nil
        end
        if info.lastAl ~= al then
            qset(0, i, 3, al)
            info.lastAl = al
        end
    elseif info.alSet then
        setPropertyFromGroup('notes', i, 'copyAlpha', true)
        info.alSet = false
        info.lastAl = nil
    end
end

local function placeSprite(cx, cy, w, h, z, A, pv, mz)
    local X, Y, kx, ky = projectSprite(cx, cy, w, h, z, A, pv)
    if not X then return nil end
    if S.mode == 'shader' and not (A == 0 and mz == Z0) then
        local xT, yT = project(cx, cy - h * 0.5, z, A, pv)
        local xB, yB = project(cx, cy + h * 0.5, z, A, pv)
        if not (xT and xB) then return nil end
        local fxT, fyT = unproject(xT, yT, mz, A, pv)
        local fxB, fyB = unproject(xB, yB, mz, A, pv)
        if not (fxT and fxB) then return nil end
        local fx, fy = (fxT + fxB) * 0.5, (fyT + fyB) * 0.5
        local jx = select(3, projectSprite(fx, fy, w, h, mz, A, pv))
        if not jx then return nil end
        return fx - w * 0.5, fy - h * 0.5, kx / jx, math.abs(fyB - fyT) / h
    end
    return X - w * 0.5, Y - h * 0.5, kx, ky
end

local function placePiece(cx, yTop, yBot, w, h, zT, zB, A, pv, mz)
    local xT, yT, nT = project(cx, yTop, zT, A, pv)
    local xB, yB, nB = project(cx, yBot, zB, A, pv)
    if not (xT and xB) then return nil end
    local kx = (Z0 / nT + Z0 / nB) * 0.5
    local plane = (S.mode == 'shader' and not (A == 0 and mz == Z0))
    if plane then
        xT, yT = unproject(xT, yT, mz, A, pv)
        xB, yB = unproject(xB, yB, mz, A, pv)
        if not (xT and xB) then return nil end
    end
    local fx, fy = (xT + xB) * 0.5, (yT + yB) * 0.5
    local vx, vy = xB - xT, yB - yT
    if plane then
        local j = select(3, projectSprite(fx, fy, w, h, mz, A, pv))
        if not j then return nil end
        kx = kx / j
    end
    local len = math.sqrt(vx * vx + vy * vy)
    local cphi = math.max(0.2, math.abs(vy) / len)
    return fx - w * 0.5, fy - h * 0.5, kx * cphi, len / h, atan2(-vx, vy) * 180 / math.pi
end

local function updateNotes(b, now)
    readGeo()
    local fresh = {}
    for i = 0, geoCount() - 1 do
        if S.notes[geo(i, 'ID')] == nil then fresh[#fresh + 1] = i end
    end
    prefetchInfo(fresh)
    local luaMode = (S.mode == 'lua')
    local ppb = pxPerBeat()
    local dirSign = downscroll and -1 or 1
    local A, pv, mz = planeParams(b)
    local overrides = 0
    local function zAt(tt)
        local phi = (math.abs(tt - now) % S.beatMs) / S.beatMs
        return mz - bounceZ * 4 * phi * (1 - phi)
    end

    for i = 0, geoCount() - 1 do
        local info = S.notes[geo(i, 'ID')]
        if info == nil then info = registerNote(i) end

        local st = S.strum[(info.must and 4 or 0) + info.nd]
        local bn = info.t / S.beatMs - CFG.beatOffset
        local ang, al = nil, nil
        local x, y, nsx, nsy = nil, nil, nil, nil

        local cEnd = info.must and PH.plySpread[1] or PH.oppSpread[1]
        if bn >= PH.compassStart and bn < cEnd then
            local k = math.floor(b)
            local theta = 90 * (k % 4) + compassAngle(b - k)
            ang = (theta - dirDeg[info.nd]) % 360
            al = info.ma * st.a0
            x = S.center[info.must and 1 or 0] + info.offX
        elseif bn >= PH.blink[1] and bn < PH.blink[2] then
            al = clamp(math.cos(2 * math.pi * b) + 1, 0, 1) * info.ma * st.a0
        end
        if al ~= nil and geo(i, 'tooLate') then al = math.min(al, 0.3) end

        if CFG.enable3D and bn >= PH.bounceStart then
            x = geo(i, 'x')
            y = geo(i, 'y')
            local px, py, kx, ky, pang
            if info.sus then
                local tA = info.t
                local tB = tA + S.beatMs / 4
                if info.isEnd then tB = tA + info.h / (ppb / S.beatMs) end
                local cyS = st.fy + st.h * 0.5
                local tTop, tBot = tA, tB
                if downscroll then tTop, tBot = tB, tA end
                local yTop = cyS + dirSign * (tTop - now) * ppb / S.beatMs
                local yBot = cyS + dirSign * (tBot - now) * ppb / S.beatMs
                px, py, kx, ky, pang = placePiece(x + info.w * 0.5, yTop, yBot, info.w, info.h,
                    zAt(tTop), zAt(tBot), A, pv, mz)
            else
                px, py, kx, ky = placeSprite(x + info.w * 0.5, y + info.h * 0.5, info.w, info.h, zAt(info.t), A, pv, mz)
            end
            if px then
                x, y, nsx, nsy, ang = px, py, info.sx * kx, info.sy * ky, pang
            else
                x = nil; al = 0
            end
        elseif (not info.must) and bn >= PH.wave[1] and bn < PH.wave[2] then
            y = geo(i, 'y')
            if info.sus then
                local h = geo(i, 'height')
                local cyS = S.strum[0].fy + S.strum[0].h * 0.5
                local tT = b + dirSign * (y - cyS) / ppb
                local tB = b + dirSign * (y + h - cyS) / ppb
                local xT, xB = waveOff(tT), waveOff(tB)
                local dx = xB - xT
                x = S.laneX[0][info.nd] + info.offX + (xT + xB) * 0.5
                ang = atan2(-dx, h) * 180 / math.pi
                local len = math.sqrt(dx * dx + h * h)
                nsx, nsy = info.sx * (h / len), info.sy * len / h
            else
                x = S.laneX[0][info.nd] + info.offX + waveOff(bn)
                nsx, nsy = info.sx, info.sy
            end
        elseif (not info.must) and bn >= PH.wave[2] and b >= PH.wave[1] - 3 and b < PH.wave[2] then
            x = S.laneX[0][info.nd] + info.offX
        elseif luaMode and CFG.enable3D and (A ~= 0 or mz ~= Z0) then
            x = geo(i, 'x')
            y = geo(i, 'y')
            local px, py, kx, ky = placeSprite(x + info.w * 0.5, y + info.h * 0.5, info.w, info.h, mz, A, pv, mz)
            if px then
                x, y, nsx, nsy = px, py, info.sx * kx, info.sy * ky
            else
                x = nil; al = 0
            end
        end

        if x ~= nil then
            qset(0, i, 0, x)
            if y ~= nil then
                qset(0, i, 1, y)
                qset(0, i, 4, nsx)
                qset(0, i, 5, nsy)
                info.wsx, info.wsy = nsx, nsy
                info.scaled = true
                S.scaleDirty = true
            end
        end
        setNoteAngle(i, info, ang)
        setNoteAlpha(i, info, al)
        if info.angSet or info.alSet then overrides = overrides + 1 end
    end
    infoCache = {}
    S.overrides = overrides
end

local function release()
    pcall(runHaxeFunction, 'nwtRelease')
    for i = 0, 7 do
        local st = S.strum[i]
        if st then
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'x', st.x0)
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'y', st.y0)
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'angle', 0)
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'alpha', st.a0)
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'scale.x', st.sx)
            pcall(setPropertyFromGroup, 'strumLineNotes', i, 'scale.y', st.sy)
        end
    end
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    if S.ready and S.mode == 'shader' then
        PUT, putN = {}, 0
        resetScroll(0, membersIndex)
        qflush()
    end
end

function onUpdate(elapsed)
    if S.disabled then return end
    if not S.ready then
        if getSongPosition() < 0 then return end
        if CFG.skipOnEasy and difficulty == 0 then S.disabled = true; return end
        if not initStrums() then return end
    end
    PUT, putN = {}, 0
    if S.scaleDirty then restoreNoteScales() end

    local b = (getSongPosition() + (elapsed or 0) * 1000 * (playbackRate or 1)) / S.beatMs - CFG.beatOffset
    for i = 0, 7 do
        local st = S.strum[i]
        local x, y, ang, al = flatStrum(st, b)
        st.fx, st.fy = x, y
        if st.lx ~= x then qset(1, i, 0, x); st.lx = x end
        if st.ly ~= y then qset(1, i, 1, y); st.ly = y end
        if st.lang ~= ang then qset(1, i, 2, ang); st.lang = ang end
        local a = al * st.a0
        if st.lal ~= a then qset(1, i, 3, a); st.lal = a end
        if st.projected then
            qset(1, i, 4, st.sx)
            qset(1, i, 5, st.sy)
            st.projected = false
        end
    end
    qflush()
end

function onUpdatePost(elapsed)
    if S.disabled or not S.ready then return end
    local now = getSongPosition()
    local b = now / S.beatMs - CFG.beatOffset

    local special = (b >= PH.compassStart - 3 and b < PH.plySpread[1] + 0.01)
        or (b >= PH.blink[1] - 3 and b < PH.blink[2] + 0.01)
        or (b >= PH.bounceStart - 3)
        or (S.mode == 'lua' and b >= PH.tilt.inStart - 3 and b < PH.tilt.outEnd + 0.01)
        or (b >= PH.wave[1] - 3 and b < PH.wave[2] + 0.01)
    PUT, putN = {}, 0
    if special or S.scaleDirty or S.overrides > 0 then
        updateNotes(b, now)
    end
    if not CFG.enable3D then
        qflush()
        return
    end

    local on, A, pv, mz = strumProjection(b)

    if S.mode == 'shader' and S.warmLeft > 0 then
        S.warmLeft = S.warmLeft - 1
        if hxError() then fallbackToLua()
        elseif S.warmLeft == 0 then runHaxeFunction('nwtWarm', {false}) end
    end

    if S.mode == 'shader' then
        if on or S.filterOn then
            local ok = runHaxeFunction('nwtFrame', {
                on and 1.0 or 0.0, on and A or 0.0, on and pv or (S.H + 0.0), on and mz or Z0 })
            if ok == false then
                fallbackToLua()
            elseif ok == nil then
                S.hxFails = S.hxFails + 1
                if S.hxFails >= 3 then fallbackToLua() end
            else
                S.hxFails = 0
            end
            S.filterOn = on
        end
        if on and S.mode == 'shader' then
            S.shaderFrames = S.shaderFrames + 1
            if S.shaderFrames == 12 and not S.shaderChecked then
                S.shaderChecked = true
                if runHaxeFunction('nwtCheck') == false then fallbackToLua() end
            end
        end
    elseif on then
        for i = 0, 7 do
            local st = S.strum[i]
            local px, py, sx, sy = projectSprite(st.fx + st.w * 0.5, st.fy + st.h * 0.5, st.w, st.h, mz, A, pv)
            if px then
                qset(1, i, 0, px - st.w * 0.5)
                qset(1, i, 1, py - st.h * 0.5)
                qset(1, i, 4, st.sx * sx)
                qset(1, i, 5, st.sy * sy)
                st.projected = true
                st.lx, st.ly = nil, nil
            else
                qset(1, i, 3, 0)
                st.lal = nil
            end
        end
    end
    qflush()
    if HXOK and S.splashUntil and getSongPosition() < S.splashUntil then runHaxeFunction('gxSplashSync', {}) end
end

function goodNoteHit(i, noteData, noteType, isSustainNote)
    if S.ready and not isSustainNote then S.splashUntil = getSongPosition() + 1000 end
end

function galaxySettle()
    if S.disabled then return end
    S.disabled = true
    if S.ready then release() end
end
