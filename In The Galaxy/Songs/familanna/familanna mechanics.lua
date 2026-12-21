local CFG = {
    timeOffset       = 0,
    missQuota        = true,
    ghostTapping     = true,
    oldInputStun     = true,
    galaxyMissHealth = 0.065,
    oldMissHealth    = 0.0475,
    missHud          = 'original',
    changeControls   = true,
    mobilePolicy     = 'toggle',
    padLayout        = 'split',
    mobileEditor     = 'always',
    showInfo         = true,
}
local BPM  = 183
local BEAT = 60000 / BPM

local KEYM = {[112] = 1, [176] = 2, [224] = 3, [256] = 0, [368] = 1, [432] = 2, [480] = 4, [544] = 0}
local inputAt = {[544] = 1, [608] = 0}
local mobileAlt = {
    toggle = {[112] = true, [176] = false, [224] = true, [256] = false, [368] = true, [432] = false, [480] = true, [544] = false},
    block  = {[112] = true, [256] = false, [368] = true, [544] = false},
}
local LABELS = {
    [1] = {'D', 'F', 'J', 'K'},
    [2] = {'A/LEFT', 'S/DOWN', 'W/UP', 'D/RIGHT'},
    [3] = {'V', 'F', 'J', 'N'},
    [4] = {'LEFT', 'DOWN', 'J', 'K'},
}
local KEYSETS = {
    [1] = {68, 0, 70, 0, 74, 0, 75, 0},
    [2] = {37, 65, 40, 83, 38, 87, 39, 68},
    [3] = {86, 0, 70, 0, 74, 0, 78, 0},
    [4] = {37, 0, 40, 0, 74, 0, 75, 0},
}
local quotaStart, quotaEnd = 608, 674
local CHECKS = {[625] = true, [641] = true, [673] = true}
local psychMiss = 0.1
local STUN = 5 / 60
local fpsOrig = 120
local DRAIN = 0.1 * fpsOrig
local fadeMsg = 0.02 * fpsOrig
local hudPath = 'galaxy/hud/'
local hudTags = {'famiMissBox', 'famiMissTar', 'famiMissNow'}

local function quotaTarget(b)
    if b < 626 then return 1 elseif b < 642 then return 3 end
    return 5
end

local HX = [==[
var famiBinds = null;

function famiPing() { return 'ok'; }

function famiOwnMode() {
    try {
        var MD = Type.resolveClass('mobile.backend.MobileData');
        if (MD == null || MD.save == null || MD.save.data == null) return -1;
        var m = MD.save.data.mobileControlsMode;
        if (m == null) return 3;
        return m;
    } catch (e:Dynamic) { return -1; }
}

function famiKeys(l1, l2, d1, d2, u1, u2, r1, r2) {
    try {
        if (famiBinds == null) famiBinds = controls.keyboardBinds.copy();
        var names = ['note_left', 'note_down', 'note_up', 'note_right'];
        var ks = [[l1, l2], [d1, d2], [u1, u2], [r1, r2]];
        for (i in 0...4) {
            var a = famiBinds.get(names[i]).copy();
            a.splice(0, a.length);
            if (ks[i][0] > 0) a.push(ks[i][0]);
            if (ks[i][1] > 0) a.push(ks[i][1]);
            famiBinds.set(names[i], a);
        }
        controls.keyboardBinds = famiBinds;
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}

function famiKeysRestore() {
    try {
        if (famiBinds != null) { controls.keyboardBinds = ClientPrefs.keyBinds; famiBinds = null; }
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}

function famiParse(s) {
    if (s == null || s == '') return null;
    var parts = Std.string(s).split(',');
    if (parts.length != 8) return null;
    var out = [];
    for (p in parts) {
        var v = Std.parseFloat(p);
        if (Math.isNaN(v)) return null;
        out.push(v);
    }
    return out;
}

function famiApplyLayout(nc, L) {
    var b = [nc.buttonLeft, nc.buttonDown, nc.buttonUp, nc.buttonRight];
    for (i in 0...4) if (b[i] == null) return;
    var W = FlxG.width;
    var H = FlxG.height;
    for (i in 0...4) {
        b[i].x = Math.max(0, Math.min(W - b[i].width, L[i * 2]));
        b[i].y = Math.max(0, Math.min(H - b[i].height, L[i * 2 + 1]));
    }
}

function famiApplyLive(layout) {
    try {
        var L = famiParse(layout);
        if (L == null) return 'ok';
        famiApplyLayout(game.mobileControls, L);
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}

function famiLayout(nc) {
    var b = [nc.buttonLeft, nc.buttonDown, nc.buttonUp, nc.buttonRight];
    for (i in 0...4) if (b[i] == null) return;
    var w = b[0].width;
    var h = b[0].height;
    if (w < 40 || h < 40) return;
    var W = FlxG.width;
    var H = FlxG.height;
    var margin = 26;
    var gap = 16;
    var y = H - h - margin;
    var xs = [margin, margin + w + gap, W - margin - 2 * w - gap, W - margin - w];
    var ex = [nc.buttonExtra, nc.buttonExtra2];
    for (i in 0...4) {
        for (k in 0...2) {
            var e = ex[k];
            if (e != null && e.visible && xs[i] < e.x + e.width && xs[i] + w > e.x && y < e.y + e.height && y + h > e.y) y = e.y - h - 10;
        }
    }
    for (i in 0...4) { b[i].x = xs[i]; b[i].y = y; }
}

function famiPad(kind, split, ?layout) {
    try {
        var MD = Type.resolveClass('mobile.backend.MobileData');
        if (MD == null) return 'error';
        if (game.mobileControls == null || game.addMobileControls == null || game.onButtonPress == null) return 'error';
        var oldC = game.mobileControls;
        var oldCam = game.mobileControlsCam;
        var vis = oldC.instance.visible;
        var prev = MD.forcedMode;
        var lay = false;
        var mode = null;
        if (kind == 1) mode = 3;
        else if (kind == 2) {
            var custom = (MD.save != null && MD.save.data != null && MD.save.data.buttons != null);
            if (custom) mode = 2; else { mode = 0; lay = split; }
        }
        MD.forcedMode = mode;
        try {
            game.addMobileControls(false);
        } catch (e:Dynamic) {
            MD.forcedMode = prev;
            try {
                var badCam = game.mobileControlsCam;
                if (badCam != null && badCam != oldCam) FlxG.cameras.remove(badCam);
                var badC = game.mobileControls;
                if (badC != null && badC != oldC && badC.instance != null) { game.remove(badC.instance); badC.instance.destroy(); }
            } catch (e2:Dynamic) {}
            game.mobileControls = oldC;
            game.mobileControlsCam = oldCam;
            return 'error';
        }
        MD.forcedMode = prev;
        var nc = game.mobileControls;
        nc.instance.visible = vis;
        var L = famiParse(layout);
        var buttons = (kind == 2);
        if (kind == 0) { var om = famiOwnMode(); buttons = (om >= 0 && om != 3); }
        if (buttons && L != null) famiApplyLayout(nc, L);
        else if (lay) famiLayout(nc);
        nc.onButtonDown.add(game.onButtonPress);
        nc.onButtonUp.add(game.onButtonRelease);
        game.remove(oldC.instance);
        oldC.instance.destroy();
        if (oldCam != null) FlxG.cameras.remove(oldCam);
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}

var famiEd = null;

function famiEdBtns() {
    var nc = game.mobileControls;
    return [nc.buttonLeft, nc.buttonDown, nc.buttonUp, nc.buttonRight];
}

function famiEdHits(r, o) {
    return r.x + 25 < o.x + o.width - 25 && r.x + r.width - 25 > o.x + 25 && r.y + 25 < o.y + o.height - 25 && r.y + r.height - 25 > o.y + 25;
}

function famiEdBad(i, nx, ny) {
    var nc = game.mobileControls;
    var b = famiEdBtns();
    var r = {x: nx, y: ny, width: b[i].width, height: b[i].height};
    for (k in 0...4) if (k != i && famiEdHits(r, b[k])) return true;
    var ex = [nc.buttonExtra, nc.buttonExtra2];
    for (k in 0...2) {
        var e = ex[k];
        if (e != null && e.visible && e.width > 0 && famiEdHits(r, e)) return true;
    }
    return false;
}

function famiEdRect(ed, x, y, w, h, color, alpha) {
    var s = new FlxSprite(x, y);
    s.makeGraphic(Std.int(w), Std.int(h), color);
    s.alpha = alpha;
    s.camera = ed.cam;
    game.add(s);
    ed.objs.push(s);
    return s;
}

function famiEdText(ed, x, y, w, txt, size) {
    var t = new FlxText(x, y, w, txt, size);
    t.setFormat(Paths.font('vcr.ttf'), size, FlxColor.WHITE, 'center');
    t.camera = ed.cam;
    game.add(t);
    ed.objs.push(t);
    return t;
}

function famiEdUi(ed, px, py) {
    for (k in 0...ed.ui.length) {
        var u = ed.ui[k];
        if (px >= u.x && px < u.x + u.w && py >= u.y && py < u.y + u.h) return k;
    }
    return -1;
}

function famiEdSay(ed, txt) {
    ed.sub.text = txt;
    ed.subT = 2;
}

function famiEdDrop(ed, i) {
    var b = famiEdBtns();
    ed.drag[i] = -1;
    ed.markOk.visible = false;
    ed.markBad.visible = false;
    if (famiEdBad(i, b[i].x, b[i].y)) {
        b[i].x = ed.sx[i];
        b[i].y = ed.sy[i];
        famiEdSay(ed, 'BUTTONS CANNOT OVERLAP');
    } else if (b[i].x != ed.sx[i] || b[i].y != ed.sy[i]) {
        ed.edited = true;
    }
}

function famiEdReset(ed) {
    famiLayout(game.mobileControls);
    ed.edited = true;
    famiEdSay(ed, 'BUTTONS RESET');
}

function famiEditOpen(ownHitbox, split, ?layout) {
    try {
        if (famiEd != null) return 'ok';
        var swapped = false;
        if (ownHitbox) {
            var r = famiPad(2, split, layout);
            if (r != 'ok') return r;
            swapped = true;
        } else {
            var L = famiParse(layout);
            if (L != null) famiApplyLayout(game.mobileControls, L);
        }
        var cam = game.camOther;
        if (cam == null) cam = game.camHUD;
        var ed = {cam: cam, objs: [], drag: [-1, -1, -1, -1], ox: [0, 0, 0, 0], oy: [0, 0, 0, 0], sx: [0, 0, 0, 0], sy: [0, 0, 0, 0],
                  ui: [], press: -1, pressId: -1, idle: 0, timeout: 60, edited: false, top: 156, sub: null, subT: 0,
                  subText: '', markOk: null, markBad: null};
        famiEd = ed;
        try {
            var W = FlxG.width;
            var H = FlxG.height;
            var b = famiEdBtns();
            for (i in 0...4) if (b[i].y < ed.top) b[i].y = ed.top;
            famiEdRect(ed, 0, 0, W, ed.top, FlxColor.BLACK, 0.8);
            famiEdText(ed, 0, 8, W, 'CUSTOMIZE YOUR BUTTONS', 30);
            ed.sub = famiEdText(ed, 0, 46, W, ed.subText, 20);
            var labels = ['RESET', 'PLAY', 'SAVE'];
            var widths = [300, 300, 340];
            var acts = [0, 2, 1];
            var colors = [FlxColor.fromRGB(110, 110, 110), FlxColor.fromRGB(40, 90, 200), FlxColor.fromRGB(30, 150, 60)];
            var x = (W - (300 + 300 + 340 + 24 * 2)) / 2;
            for (k in 0...3) {
                var spr = famiEdRect(ed, x, 78, widths[k], 60, colors[k], 1);
                famiEdText(ed, x, 94, widths[k], labels[k], 26);
                ed.ui.push({x: x, y: 78, w: widths[k], h: 60, spr: spr, act: acts[k]});
                x += widths[k] + 24;
            }
            ed.markOk = famiEdRect(ed, 0, 0, b[0].width + 16, b[0].height + 16, FlxColor.YELLOW, 0.35);
            ed.markBad = famiEdRect(ed, 0, 0, b[0].width + 16, b[0].height + 16, FlxColor.RED, 0.45);
            ed.markOk.visible = false;
            ed.markBad.visible = false;
        } catch (e:Dynamic) {
            famiEditClose();
            if (swapped) famiPad(0, split, layout);
            return 'error';
        }
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}

function famiEditFrame(elapsed) {
    try {
        var ed = famiEd;
        if (ed == null) return 0;
        var dt = (elapsed == null) ? 0 : elapsed;
        var cam = game.mobileControlsCam;
        if (cam == null) cam = ed.cam;
        var b = famiEdBtns();
        var W = FlxG.width;
        var H = FlxG.height;
        var act = 0;
        var any = false;
        var seen = [false, false, false, false];
        if (ed.subT > 0) {
            ed.subT -= dt;
            if (ed.subT <= 0) ed.sub.text = ed.subText;
        }
        for (t in FlxG.touches.list) {
            if (t == null) continue;
            any = true;
            var p = t.getWorldPosition(cam);
            var px = p.x;
            var py = p.y;
            p.put();
            var id = t.touchPointID;
            if (t.justPressed) {
                var u = famiEdUi(ed, px, py);
                if (u >= 0) {
                    ed.press = u;
                    ed.pressId = id;
                    ed.ui[u].spr.alpha = 0.6;
                } else {
                    var best = -1;
                    var bestD = 1000000000;
                    for (i in 0...4) {
                        if (ed.drag[i] < 0 && px >= b[i].x && px < b[i].x + b[i].width && py >= b[i].y && py < b[i].y + b[i].height) {
                            var dx = px - (b[i].x + b[i].width / 2);
                            var dy = py - (b[i].y + b[i].height / 2);
                            if (dx * dx + dy * dy < bestD) {
                                bestD = dx * dx + dy * dy;
                                best = i;
                            }
                        }
                    }
                    if (best >= 0) {
                        ed.drag[best] = id;
                        ed.ox[best] = px - b[best].x;
                        ed.oy[best] = py - b[best].y;
                        ed.sx[best] = b[best].x;
                        ed.sy[best] = b[best].y;
                    }
                }
            }
            if (ed.pressId == id && t.justReleased) {
                var u2 = famiEdUi(ed, px, py);
                if (u2 == ed.press) {
                    var a = ed.ui[u2].act;
                    if (a == 0) famiEdReset(ed);
                    else act = a;
                }
                ed.ui[ed.press].spr.alpha = 1;
                ed.press = -1;
                ed.pressId = -1;
            }
            for (i in 0...4) {
                if (ed.drag[i] == id) {
                    seen[i] = true;
                    if (t.justReleased) famiEdDrop(ed, i);
                    else if (t.pressed) {
                        var nx = Math.max(0, Math.min(W - b[i].width, px - ed.ox[i]));
                        var ny = Math.max(ed.top, Math.min(H - b[i].height, py - ed.oy[i]));
                        b[i].x = nx;
                        b[i].y = ny;
                        var bad = famiEdBad(i, nx, ny);
                        var mk = bad ? ed.markBad : ed.markOk;
                        var mo = bad ? ed.markOk : ed.markBad;
                        mk.x = nx - 8;
                        mk.y = ny - 8;
                        mk.visible = true;
                        mo.visible = false;
                    }
                }
            }
        }
        for (i in 0...4) if (ed.drag[i] >= 0 && !seen[i]) famiEdDrop(ed, i);
        if (ed.pressId >= 0) {
            var still = false;
            for (t in FlxG.touches.list) if (t != null && t.touchPointID == ed.pressId) still = true;
            if (!still) {
                ed.ui[ed.press].spr.alpha = 1;
                ed.press = -1;
                ed.pressId = -1;
            }
        }
        if (any) ed.idle = 0; else ed.idle += dt;
        if (ed.idle >= ed.timeout) act = 3;
        try { if (FlxG.android != null && FlxG.android.justReleased.BACK) act = 2; } catch (e2:Dynamic) {}
        return act;
    } catch (e:Dynamic) { return 'error'; }
}

function famiEditPositions() {
    try {
        if (famiEd == null) return '';
        var b = famiEdBtns();
        var out = [];
        for (i in 0...4) {
            out.push(Std.string(Math.round(b[i].x)));
            out.push(Std.string(Math.round(b[i].y)));
        }
        return out.join(',');
    } catch (e:Dynamic) { return 'error'; }
}

function famiEditEdited() {
    return (famiEd != null && famiEd.edited) ? 1 : 0;
}

function famiEditClose() {
    try {
        var ed = famiEd;
        famiEd = null;
        if (ed == null) return 'ok';
        for (o in ed.objs) {
            try { game.remove(o); o.destroy(); } catch (e2:Dynamic) {}
        }
        return 'ok';
    } catch (e:Dynamic) { return 'error'; }
}
]==]

local S = {
    ready = false, disabled = false, lastBeat = -99999,
    inp = 0,
    tar = 0, now = 0,
    ghostOrig = nil, ghostTouched = false,
    touch = false, ownHitbox = true, padAlt = false,
    hxOk = false, keysDirty = false, controlsOff = false,
    hud = 0, hudLast = nil, hudColor = nil, hudText = nil,
    hudImg = false, hudN = 0, hudT = 0, qLast = nil,
    msgAlpha = {famiInp = 0, famiCtl = 0}, msgFadeAt = {}, msgRate = {},
    lab = {0, 0, 0, 0}, labFadeAt = nil, labOn = false, labDown = false,
    stun = 0,
    layout = nil, saveInit = false,
    editing = false, editDone = false, wantEditor = false,
}

local SAVE, saveDir = 'familannaButtons', 'InTheGalaxy'

local function layoutToString(t)
    local out = {}
    for i = 1, 8 do out[i] = string.format('%d', math.floor(t[i] + 0.5)) end
    return table.concat(out, ',')
end

local function layoutFromString(str, w, h)
    if type(str) ~= 'string' or str == '' then return nil end
    local t = {}
    for v in str:gmatch('[^,]+') do
        local n = tonumber(v)
        if n == nil or n ~= n or n == math.huge or n == -math.huge then return nil end
        t[#t + 1] = n
    end
    if #t ~= 8 then return nil end
    local W, H = screenWidth or 1280, screenHeight or 720
    w, h = tonumber(w) or 0, tonumber(h) or 0
    if w > 0 and h > 0 and (w ~= W or h ~= H) then
        for i = 1, 8, 2 do t[i] = t[i] * W / w; t[i + 1] = t[i + 1] * H / h end
    end
    return t
end

local function saveOpen()
    if not S.saveInit then
        S.saveInit = true
        initSaveData(SAVE, saveDir)
    end
end

local function loadLayout(field)
    local ok, r = pcall(function()
        saveOpen()
        return layoutFromString(getDataFromSave(SAVE, field, ''), getDataFromSave(SAVE, field .. 'W', 0), getDataFromSave(SAVE, field .. 'H', 0))
    end)
    if ok then return r end
    return nil
end

local function storeLayout(field, t)
    local ok = pcall(function()
        saveOpen()
        setDataFromSave(SAVE, field, t and layoutToString(t) or '')
        setDataFromSave(SAVE, field .. 'W', screenWidth or 1280)
        setDataFromSave(SAVE, field .. 'H', screenHeight or 720)
        flushSaveData(SAVE)
    end)
    return ok
end

local function layoutArg() return S.layout and layoutToString(S.layout) or '' end

local function mkText(tag, text, width, x, y, size)
    makeLuaText(tag, text, width, x, y)
    setTextSize(tag, size)
    setTextColor(tag, 'FFFFFF')
    setTextBorder(tag, 2, '000000')
    setTextAlignment(tag, 'center')
    setObjectCamera(tag, 'camHUD')
    setProperty(tag .. '.alpha', 0)
    addLuaText(tag)
end

local function setAlpha(tag, a) setProperty(tag .. '.alpha', a) end

local function showMsg(tag, text, y, fadeBeat, rate)
    if not CFG.showInfo then return end
    setTextString(tag, text)
    setProperty(tag .. '.y', y)
    S.msgAlpha[tag] = 1
    S.msgFadeAt[tag] = fadeBeat
    S.msgRate[tag] = rate
    setAlpha(tag, 1)
end

local function showLabels(km, fadeBeat)
    if not CFG.showInfo then return end
    local list = LABELS[km]
    if list == nil then
        for i = 1, 4 do S.lab[i] = 0; setAlpha('famiKey' .. i, 0) end
        setTextString('famiKey2', 'default'); S.lab[2] = 1; setAlpha('famiKey2', 1)
    else
        for i = 1, 4 do setTextString('famiKey' .. i, list[i]); S.lab[i] = 1; setAlpha('famiKey' .. i, 1) end
    end
    S.labFadeAt = fadeBeat
end

local function setGhost(v)
    if S.ghostOrig == nil then return end
    S.ghostTouched = true
    setPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping', v)
end

local function setInput(inp, beat)
    S.inp = inp
    if CFG.ghostTapping then setGhost(inp == 0) end
    if inp == 1 then
        showMsg('famiInp', '(OLD INPUT)', 400, beat + 20, fadeMsg)
    else
        if beat >= quotaStart then showMsg('famiInp', '(GALAXY INPUT)', 500, beat + 8, fadeMsg) end
    end
end

local function hx(name, ...)
    local ok, r = pcall(runHaxeFunction, name, {...})
    if not ok or r == nil then return 'error' end
    return r
end

local function controlsFail()
    S.controlsOff = true
end

local function applyKeym(km, beat)
    if S.controlsOff then return end
    if S.touch then
        local altMap = mobileAlt[CFG.mobilePolicy] or mobileAlt.toggle
        local want = altMap[beat]
        if want == nil or want == S.padAlt then return end
        local kind = 0
        if want then kind = S.ownHitbox and 2 or 1 end
        local r = hx('famiPad', kind, CFG.padLayout == 'split', layoutArg())
        if r ~= 'ok' then controlsFail(); return end
        S.padAlt = want
        local name
        if want then name = S.ownHitbox and 'BUTTONS' or 'HITBOX' else name = S.ownHitbox and 'HITBOX' or 'BUTTONS' end
        showMsg('famiCtl', 'CONTROLS: ' .. name, 330, beat + 20, 1.2)
    else
        local ks = KEYSETS[km]
        local r
        if ks == nil then
            r = hx('famiKeysRestore'); S.keysDirty = false
        else
            r = hx('famiKeys', ks[1], ks[2], ks[3], ks[4], ks[5], ks[6], ks[7], ks[8]); S.keysDirty = true
        end
        if r ~= 'ok' then controlsFail(); return end
        showLabels(km, beat + (km == 0 and 16 or 20))
    end
end

local function drain(elapsed)
    if getProperty('practiceMode') == true or botPlay then return end
    setProperty('health', getProperty('health') - DRAIN * (elapsed or 0))
end

local function digit(n)
    n = math.floor(n)
    if n < 0 then return 0 elseif n > 9 then return 9 end
    return n
end

local function quotaFrame(b, elapsed)
    local q = S.qLast
    S.qLast = b
    if q ~= nil and b > q + 1 then
        if q < quotaStart and b > quotaStart and b < quotaEnd then
            S.tar = quotaTarget(b); S.now = 0; S.hud = 1
        elseif q >= quotaStart and q < quotaEnd then
            for c in pairs(CHECKS) do
                if c > q and c < b and S.now ~= S.tar then drain(BEAT / 1000) end
            end
            if b < quotaEnd and quotaTarget(q) ~= quotaTarget(b) then S.now = 0; S.tar = quotaTarget(b) end
        end
    end

    if b == quotaStart then S.tar = 1; S.now = 0; S.hud = 1 end
    if b > quotaStart and b < quotaEnd then
        if S.now > S.tar then drain(elapsed) end
    end
    if CHECKS[b] then
        if S.now ~= S.tar then drain(elapsed) end
    end
    local draw = (b >= quotaStart and b < quotaEnd)
    local shownNow, shownTar = S.now, S.tar
    if b == 626 then S.now = 0; S.tar = 3 end
    if b == 642 then S.now = 0; S.tar = 5 end
    if b >= quotaEnd then S.hud = math.max(0, S.hud - DRAIN * (elapsed or 0)) end
    if S.hud > 0 or S.hudLast ~= 0 then
        if S.hudImg then
            if draw then
                local n, t = digit(shownNow), digit(shownTar)
                if n ~= S.hudN then loadGraphic('famiMissNow', hudPath .. 'num' .. n); S.hudN = n end
                if t ~= S.hudT then loadGraphic('famiMissTar', hudPath .. 'num' .. t); S.hudT = t end
            end
            if S.hud ~= S.hudLast then
                for index, tag in ipairs(hudTags) do setAlpha(tag, S.hud) end
                S.hudLast = S.hud
            end
        else
            if draw then
                local txt = shownNow .. ' / ' .. shownTar
                if txt ~= S.hudText then setTextString('famiMissNum', txt); S.hudText = txt end
                local col = (shownNow == shownTar) and '55FF55' or ((shownNow > shownTar) and 'FF4040' or 'FFFFFF')
                if col ~= S.hudColor then setTextColor('famiMissNum', col); S.hudColor = col end
            end
            if S.hud ~= S.hudLast then setAlpha('famiMissNum', S.hud); setAlpha('famiMissLabel', S.hud); S.hudLast = S.hud end
        end
    end
end

local function syncTo(b)
    local ib, iv = -1, 0
    for beat, v in pairs(inputAt) do if beat <= b and beat > ib then ib, iv = beat, v end end
    if CFG.ghostTapping then setInput(iv, ib) end
    if CFG.changeControls then
        local tbl = S.touch and (mobileAlt[CFG.mobilePolicy] or mobileAlt.toggle) or KEYM
        local kb = -1
        for beat in pairs(tbl) do if beat <= b and beat > kb then kb = beat end end
        if kb >= 0 then applyKeym(KEYM[kb], kb) end
    end
    if CFG.missQuota and b > quotaStart and b < quotaEnd then
        S.hud = 1; S.now = 0
        S.tar = (b >= 642) and 5 or ((b >= 626) and 3 or 1)
    end
end

local function enterBeat(b)
    if CFG.ghostTapping and inputAt[b] ~= nil then setInput(inputAt[b], b) end
    if CFG.changeControls and KEYM[b] ~= nil then applyKeym(KEYM[b], b) end
end

local function fadeTexts(b, elapsed)
    for tag, fadeAt in pairs(S.msgFadeAt) do
        if S.msgAlpha[tag] > 0 and b >= fadeAt then
            S.msgAlpha[tag] = math.max(0, S.msgAlpha[tag] - S.msgRate[tag] * (elapsed or 0))
            setAlpha(tag, S.msgAlpha[tag])
        end
    end
    if S.labFadeAt ~= nil and b >= S.labFadeAt then
        for i = 1, 4 do
            if S.lab[i] > 0 then S.lab[i] = math.max(0, S.lab[i] - DRAIN * (elapsed or 0)); setAlpha('famiKey' .. i, S.lab[i]) end
        end
    end
end

local function followStrums()
    for i = 1, 4 do
        if S.lab[i] > 0 then
            local x = getPropertyFromGroup('playerStrums', i - 1, 'x')
            local y = getPropertyFromGroup('playerStrums', i - 1, 'y')
            if type(x) == 'number' and type(y) == 'number' then
                setProperty('famiKey' .. i .. '.x', x)
                setProperty('famiKey' .. i .. '.y', S.labDown and (y - 44) or (y + 118))
            end
        end
    end
end

local function restore()
    if S.editing then
        S.editing = false
        pcall(runHaxeFunction, 'famiEditClose', {})
    end
    if S.stun > 0 then
        S.stun = 0
        pcall(setProperty, 'boyfriend.stunned', false)
    end
    if S.ghostTouched and S.ghostOrig ~= nil then
        pcall(setPropertyFromClass, 'backend.ClientPrefs', 'data.ghostTapping', S.ghostOrig)
        S.ghostTouched = false
    end
    if S.keysDirty then
        pcall(runHaxeFunction, 'famiKeysRestore', {})
        S.keysDirty = false
    end
end

local function fail()
    if S.disabled then return end
    S.disabled = true
    local wasEditing = S.editing
    local resume = S.editing or (S.wantEditor and not S.editDone)
    pcall(restore)
    if resume then
        S.editing, S.editDone, S.wantEditor = false, true, false
        if wasEditing and S.ownHitbox and S.padAlt then
            pcall(runHaxeFunction, 'famiPad', {0, false, ''})
            S.padAlt = false
        end
        pcall(setProperty, 'inCutscene', false)
        pcall(startCountdown)
    end
end

local function wantsEditor()
    if S.editDone or S.disabled or S.editing then return false end
    if CFG.mobileEditor == 'off' or not CFG.changeControls then return false end
    local bt = buildTarget or ''
    if not (bt == 'android' or bt == 'ios') then return false end
    if (deaths or 0) > 0 then return false end
    if CFG.mobileEditor == 'first' and loadLayout('layout') ~= nil then return false end
    return true
end

local function openEditor()
    if S.editing then return true end
    if S.disabled or S.controlsOff or not S.hxOk then return false end
    local r = hx('famiEditOpen', S.ownHitbox, CFG.padLayout == 'split', layoutArg())
    if r ~= 'ok' then return false end
    S.editing = true
    if S.ownHitbox then S.padAlt = true end
    return true
end

local function finishEditor(action)
    local t, edited = nil, false
    if S.editing then
        local p = hx('famiEditPositions')
        edited = (tonumber(hx('famiEditEdited')) or 0) == 1
        if type(p) == 'string' then t = layoutFromString(p) end
        hx('famiEditClose')
    end
    S.editing, S.editDone, S.wantEditor = false, true, false
    if action == 'save' then
        if t then S.layout = t end
        if t and storeLayout('layout', t) then
            showMsg('famiCtl', 'LAYOUT SAVED', 330, 4, 1.2)
        else
            showMsg('famiCtl', 'COULD NOT SAVE LAYOUT', 330, 4, 1.2)
        end
    elseif t and edited and action ~= 'skip' then
        S.layout = t
        storeLayout('retry', t)
    end
    if S.ownHitbox and S.padAlt and not S.controlsOff then
        local r = hx('famiPad', 0, CFG.padLayout == 'split', layoutArg())
        if r == 'ok' then S.padAlt = false else controlsFail() end
    end
    setProperty('inCutscene', false)
    pcall(startCountdown)
end

local function editFrame(elapsed)
    local r = runHaxeFunction('famiEditFrame', {elapsed or 0})
    if r == nil or type(r) == 'string' then
        finishEditor('skip')
    elseif r == 1 then finishEditor('save')
    elseif r == 2 then finishEditor('play')
    elseif r == 3 then finishEditor('timeout')
    end
end

local function create()
    local bt = buildTarget or ''
    S.touch = (bt == 'android' or bt == 'ios')
    S.labDown = (downscroll == true)
    local W = screenWidth or 1280

    if S.touch and CFG.changeControls then
        S.layout = loadLayout('layout')
        if (deaths or 0) > 0 then
            S.layout = loadLayout('retry') or S.layout
        else
            local okR, retryStr = pcall(function() saveOpen(); return getDataFromSave(SAVE, 'retry', '') end)
            if okR and retryStr ~= nil and retryStr ~= '' then storeLayout('retry', nil) end
        end
    end

    S.ghostOrig = getPropertyFromClass('backend.ClientPrefs', 'data.ghostTapping')
    if type(S.ghostOrig) ~= 'boolean' then
        S.ghostOrig = nil
        CFG.ghostTapping = false
    end
    if CFG.ghostTapping then for i = 1, 3 do pcall(precacheSound, 'missnote' .. i) end end

    mkText('famiInp', '', W, 0, 400, 30)
    mkText('famiCtl', '', W, 0, 330, 30)
    for i = 1, 4 do mkText('famiKey' .. i, '', 110, 0, 0, 22) end
    if CFG.missHud == 'original' and not checkFileExists('images/' .. hudPath .. 'misses.png') then
        CFG.missHud = 'text'
    end
    if CFG.missHud == 'original' then
        S.hudImg = true
        for i = 0, 9 do precacheImage(hudPath .. 'num' .. i) end
        local function spr(tag, img, x, y)
            makeLuaSprite(tag, hudPath .. img, x, y)
            setObjectCamera(tag, 'camHUD')
            setScrollFactor(tag, 0, 0)
            setProperty(tag .. '.antialiasing', true)
            setProperty(tag .. '.alpha', 0)
            addLuaSprite(tag, true)
        end
        spr('famiMissBox', 'misses', 515, 225)
        spr('famiMissTar', 'num0', 665, 370)
        spr('famiMissNow', 'num0', 522, 279)
    else
        mkText('famiMissLabel', 'MISSES', W, 0, 205, 34)
        mkText('famiMissNum', '0 / 0', W, 0, 245, 84)
    end

    if CFG.changeControls then
        runHaxeCode(HX)
        local r = runHaxeFunction('famiPing')
        S.hxOk = (r == 'ok')
        if not S.hxOk then
            controlsFail()
        elseif S.touch then
            local m = tonumber(runHaxeFunction('famiOwnMode'))
            if m == nil or m < 0 then controlsFail()
            else
                S.ownHitbox = (m == 3)
                if S.layout and not S.ownHitbox then
                    local rl = hx('famiApplyLive', layoutArg())
                    if rl ~= 'ok' then controlsFail() end
                end
            end
        end
    end
    S.ready = true
end

local function stunFrame(elapsed)
    if S.stun > 0 then
        S.stun = S.stun - (elapsed or 0)
        if S.stun <= 0.0001 then
            S.stun = 0
            setProperty('boyfriend.stunned', false)
        end
    end
end

local function update(elapsed)
    if not S.ready then return end
    local rate = playbackRate or 1
    if rate == 0 then rate = 1 end
    local p = getSongPosition() + (elapsed or 0) * 1000 * rate - CFG.timeOffset
    stunFrame(elapsed)
    if p < 0 then return end
    local b = math.floor(p / BEAT)
    if b ~= S.lastBeat then
        local from = b
        if S.lastBeat > -1000 then from = S.lastBeat + 1 else syncTo(b - 1) end
        for k = from, b do enterBeat(k) end
        S.lastBeat = b
    end
    if CFG.missQuota then quotaFrame(b, elapsed) end
    fadeTexts(b, elapsed)
end

function onCreatePost()
    local ok = pcall(create)
    if not ok then fail(); return end
    if S.wantEditor and not S.editing and not S.editDone then
        local ok2 = pcall(function()
            if not openEditor() then finishEditor('skip') end
        end)
        if not ok2 then fail() end
    end
end

local function startGate()
    if S.disabled or S.editDone then return end
    if S.editing then setProperty('inCutscene', true); return Function_Stop end
    if not wantsEditor() then S.editDone = true; return end
    S.wantEditor = true
    setProperty('inCutscene', true)
    if S.ready and not openEditor() then
        S.editDone, S.wantEditor = true, false
        setProperty('inCutscene', false)
        return
    end
    return Function_Stop
end

function onStartCountdown()
    local ok, r = pcall(startGate)
    if not ok then
        S.editing, S.editDone, S.wantEditor = false, true, false
        pcall(runHaxeFunction, 'famiEditClose', {})
        pcall(setProperty, 'inCutscene', false)
        return
    end
    return r
end

function onUpdate(elapsed)
    if S.disabled then return end
    if S.editing then
        if not pcall(editFrame, elapsed) then fail() end
        return
    end
    if not pcall(update, elapsed) then fail() end
end

function onUpdatePost(elapsed)
    if S.disabled or not S.ready then return end
    if not pcall(followStrums) then fail() end
end

function noteMiss(membersIndex, noteData, noteType, isSustainNote)
    if S.disabled or not S.ready or isSustainNote then return end
    local ok = pcall(function()
        S.now = S.now + 1
        local want = nil
        if CFG.ghostTapping then
            if S.inp == 0 then want = CFG.galaxyMissHealth else want = CFG.oldMissHealth end
        end
        if want then
            local base = getPropertyFromGroup('notes', membersIndex, 'missHealth')
            if type(base) ~= 'number' then base = psychMiss end
            local loss = getProperty('healthLoss')
            if type(loss) ~= 'number' then loss = 1 end
            setProperty('health', getProperty('health') - (want - base) * loss)
        end
    end)
    if not ok then fail() end
end

function noteMissPress(direction)
    if S.disabled or not S.ready then return end
    local ok = pcall(function()
        if CFG.ghostTapping and CFG.oldInputStun and S.inp == 1 and S.stun <= 0 and getProperty('boyfriend.stunned') ~= true then
            setProperty('boyfriend.stunned', true)
            S.stun = STUN
        end
    end)
    if not ok then fail() end
end

function onEndSong() pcall(restore) end
function onGameOver() pcall(restore) end
function onDestroy() pcall(restore) end
