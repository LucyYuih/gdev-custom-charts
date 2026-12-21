local galaxySongs = {tutorial = true, galaxy = true, game = true, kastimagina = true, familanna = true,
                      cona = true, underworld = true, cyber = true, newton = true, destiny = true, peace = true}
local SKIN = 'galaxy/NOTE assets'
local SPLASH = 'galaxy/noteSplashes'
local ORIGINAL = {cona = true, underworld = true, destiny = true, peace = true}

local json = {}
do
    local function skipws(s, i)
        local e = select(2, s:find('^[ \t\r\n]*', i))
        return e + 1
    end
    local decodeValue
    local ESC = {['"'] = '"', ['\\'] = '\\', ['/'] = '/', b = '\b', f = '\f', n = '\n', r = '\r', t = '\t'}

    local function decodeString(s, i)
        i = i + 1
        local out = {}
        while i <= #s do
            local c = s:sub(i, i)
            if c == '"' then return table.concat(out), i + 1 end
            if c == '\\' then
                local n = s:sub(i + 1, i + 1)
                if ESC[n] then out[#out + 1] = ESC[n]; i = i + 2
                elseif n == 'u' then
                    local cp = tonumber(s:sub(i + 2, i + 5), 16) or 63
                    if cp < 128 then out[#out + 1] = string.char(cp)
                    elseif cp < 2048 then out[#out + 1] = string.char(192 + math.floor(cp / 64), 128 + cp % 64)
                    else out[#out + 1] = string.char(224 + math.floor(cp / 4096), 128 + math.floor(cp / 64) % 64, 128 + cp % 64) end
                    i = i + 6
                else out[#out + 1] = n; i = i + 2 end
            else
                out[#out + 1] = c; i = i + 1
            end
        end
        return table.concat(out), i
    end

    local function decodeNumber(s, i)
        local e = select(2, s:find('^[%d%+%-%.eE]+', i))
        return tonumber(s:sub(i, e)), e + 1
    end

    local function decodeArray(s, i)
        i = skipws(s, i + 1)
        local arr, n = {}, 0
        if s:sub(i, i) == ']' then return arr, i + 1 end
        while true do
            local v
            v, i = decodeValue(s, i)
            n = n + 1; arr[n] = v
            i = skipws(s, i)
            local c = s:sub(i, i)
            if c == ',' then i = skipws(s, i + 1) else return arr, i + 1 end
        end
    end

    local function decodeObject(s, i)
        i = skipws(s, i + 1)
        local obj = {}
        if s:sub(i, i) == '}' then return obj, i + 1 end
        while s:sub(i, i) == '"' do
            local k, v
            k, i = decodeString(s, i)
            i = skipws(s, i)
            if s:sub(i, i) ~= ':' then return obj, i + 1 end
            v, i = decodeValue(s, skipws(s, i + 1))
            obj[k] = v
            i = skipws(s, i)
            if s:sub(i, i) == ',' then i = skipws(s, i + 1) else return obj, i + 1 end
        end
        return obj, i + 1
    end

    decodeValue = function(s, i)
        i = skipws(s, i)
        local c = s:sub(i, i)
        if c == '{' then return decodeObject(s, i)
        elseif c == '[' then return decodeArray(s, i)
        elseif c == '"' then return decodeString(s, i)
        elseif s:sub(i, i + 3) == 'true' then return true, i + 4
        elseif s:sub(i, i + 4) == 'false' then return false, i + 5
        elseif s:sub(i, i + 3) == 'null' then return nil, i + 4
        elseif c:match('[%d%+%-]') then return decodeNumber(s, i) end
        return nil, i + 1
    end

    function json.decode(s) return (decodeValue(s, 1)) end
end

local function dataKey(path)
    local segs, last = {}, nil
    for seg in path:gmatch('[^/\\]+') do
        segs[#segs + 1] = seg
        if seg == 'data' then last = #segs end
    end
    if last == nil then return nil end
    return table.concat(segs, '/', last)
end

local function readChart()
    if type(chartPath) ~= 'string' or chartPath == '' then return nil end
    local ok, f = pcall(io.open, chartPath, 'r')
    if ok and f then
        local raw = f:read('*a')
        f:close()
        if raw and raw ~= '' then return raw end
    end
    local tries = {}
    local key = dataKey(chartPath)
    if key then tries[#tries + 1] = {key, true}; tries[#tries + 1] = {key, false} end
    tries[#tries + 1] = {chartPath, true}
    for index, t in ipairs(tries) do
        local ok2, raw = pcall(getTextFromFile, t[1], t[2])
        if ok2 and type(raw) == 'string' and raw ~= '' then return raw end
    end
    return nil
end

local function galaxySide(fl, mustSection)
    if (fl > 3 and fl < 10) or (fl >= 10 and fl % 10 > 3) then return not mustSection end
    return mustSection
end

local function slot(t, must) return math.floor(t + 0.5) .. (must and ':1' or ':0') end

local function pickLane(busy, want)
    if want ~= nil and not busy[want] then return want end
    local free = {}
    for l = 0, 3 do if not busy[l] then free[#free + 1] = l end end
    if #free == 0 then return want or getRandomInt(0, 3) end
    return free[getRandomInt(1, #free)]
end

local function buildPlan(song)
    local list = {}
    local dropEvents = (song.events == nil)
    for si, sec in ipairs(song.notes) do
        local ms = (sec.mustHitSection == true)
        local idx = 0
        for index, sn in ipairs(sec.sectionNotes or {}) do
            local raw = tonumber(sn[2])
            if raw ~= nil and raw < 0 then
                if not dropEvents then idx = idx + 1 end
            elseif raw ~= nil then
                local fl = math.floor(raw)
                local psychMust = (raw < 4) == ms
                list[#list + 1] = {
                    si = si - 1, ni = idx, t = tonumber(sn[1]) or 0, raw = raw, fl = fl,
                    len = tonumber(sn[3]) or 0, mode = math.floor(fl / 10),
                    must = galaxySide(fl, ms), pv = raw % 4 + (psychMust and 0 or 4),
                }
                idx = idx + 1
            end
        end
    end

    local busy = {}
    local function mark(e)
        local k = slot(e.t, e.must)
        busy[k] = busy[k] or {}
        busy[k][e.lane] = true
    end
    for index, e in ipairs(list) do
        if e.mode == 4 then e.lane = (e.fl - 40) % 4
        elseif e.mode < 1 or e.mode > 3 then e.lane = e.fl % 4 end
        if e.lane then mark(e) end
    end
    local randoms, replay = {}, 0
    for index, e in ipairs(list) do
        if e.lane == nil then
            local b = busy[slot(e.t, e.must)] or {}
            if e.mode == 1 then
                e.lane = pickLane(b)
                randoms[#randoms + 1] = e.lane
            elseif e.mode == 2 then
                replay = replay + 1
                e.lane = pickLane(b, randoms[replay] or (e.fl % 4))
            else
                e.lane = pickLane(b)
            end
            e.random = true
            mark(e)
        end
    end

    local groups = {}
    for index, e in ipairs(list) do
        local k = slot(e.t, e.must) .. ':' .. e.lane
        local g = groups[k]
        if g == nil then groups[k] = {e} else g[#g + 1] = e end
    end
    for entry, g in pairs(groups) do
        if #g > 1 then
            local keep = g[1]
            for k = 2, #g do if g[k].len > keep.len then keep = g[k] end end
            for index, e in ipairs(g) do
                if e ~= keep then
                    e.dup = true
                    if e.len ~= keep.len then e.newLen = keep.len end
                end
            end
        end
    end

    for index, e in ipairs(list) do e.tv = e.lane + (e.must and 0 or 4) end
    return list
end

local function remapCsv(list)
    local out = {}
    for index, e in ipairs(list) do
        if e.random or e.newLen or math.floor(e.pv + 1e-9) ~= e.tv then
            out[#out + 1] = string.format('%d,%d,%.6f,%.6f,%d,%.6f,%d,%s', e.si, e.ni, e.t, e.pv, e.tv,
                e.newLen or -1, e.newLen and 1 or 0, e.random and '1' or '0')
        end
    end
    return table.concat(out, ';')
end

local function analyze(list)
    local lanesAt, ends = {}, {}
    for index, e in ipairs(list) do
        if not e.dup then
            local k = slot(e.t, e.must)
            lanesAt[k] = lanesAt[k] or {}
            lanesAt[k][e.lane] = true
        end
    end

    local releases = {}
    for index, e in ipairs(list) do
        if e.mode == 4 and not e.dup then
            local endTime = e.t + e.len
            local synced = false
            for other, o in ipairs(list) do
                if o ~= e and not o.dup and o.must == e.must then
                    if math.abs(endTime - o.t) < 5 then
                        synced = true
                        ends[#ends + 1] = {endTime, e.must}
                    elseif o.mode == 4 and math.abs(endTime - o.t - o.len) < 5 then
                        synced = true
                    end
                end
            end
            releases[#releases + 1] = string.format('%.4f,%d,%d,%d', endTime, e.lane, e.must and 1 or 0, synced and 1 or 0)
        end
    end

    local keys = {}
    for index, e in ipairs(list) do
        if not e.dup then
            local n = 0
            for entry in pairs(lanesAt[slot(e.t, e.must)]) do n = n + 1 end
            local sync = n > 1
            if not sync then
                for endIndex, s in ipairs(ends) do
                    if s[2] == e.must and math.abs(s[1] - e.t) < 5 then sync = true; break end
                end
            end
            if sync then keys[#keys + 1] = math.floor(e.t + 0.5) .. ':' .. e.lane .. (e.must and ':1' or ':0') end
        end
    end
    return keys, releases
end

local HX = [[
function gxPing() { return true; }

function gxRemap(csv) {
    var secs = PlayState.SONG.notes;
    var done = 0;
    for (p in csv.split(';')) {
        if (p == '') continue;
        var f = p.split(',');
        var si = Std.parseInt(f[0]);
        var ni = Std.parseInt(f[1]);
        if (si == null || ni == null || si < 0 || si >= secs.length) continue;
        var arr = secs[si].sectionNotes;
        if (arr == null || ni < 0 || ni >= arr.length) continue;
        var n = arr[ni];
        if (Math.abs(n[0] - Std.parseFloat(f[2])) > 1) continue;
        var cur = n[1];
        var tv = Std.parseInt(f[4]);
        var ok = Math.abs(cur - Std.parseFloat(f[3])) < 0.001 || cur == tv;
        if (!ok && f[7] == '1') ok = ((cur < 4) == (tv < 4));
        if (!ok) continue;
        n[1] = tv;
        if (f[6] == '1') n[2] = Std.parseFloat(f[5]);
        done += 1;
    }
    return done;
}

function gxApplySync(keys) {
    var count = 0;
    for (n in game.unspawnNotes) {
        if (n.isSustainNote) continue;
        var k = ',' + Math.round(n.strumTime) + ':' + n.noteData + ':' + (n.mustPress ? '1' : '0') + ',';
        if (keys.indexOf(k) >= 0) {
            n.texture = 'galaxy/NOTE assets sync';
            count += 1;
        }
    }
    return count;
}

function gxAddRelease(csv) {
    var made = 0;
    for (p in csv.split(';')) {
        if (p == '') continue;
        var f = p.split(',');
        var n = new Note(Std.parseFloat(f[0]), Std.parseInt(f[1]), null, false);
        n.mustPress = (f[2] == '1');
        n.noteType = 'GalaxyRelease';
        n.texture = (f[3] == '1') ? 'galaxy/NOTE assets syncrelease' : 'galaxy/NOTE assets release';
        n.noAnimation = true;
        n.blockHit = n.mustPress;
        n.scrollFactor.set();
        game.unspawnNotes.push(n);
        made += 1;
    }
    game.unspawnNotes.sort(PlayState.sortByTime);
    return made;
}

function gxHit(n) {
    n.blockHit = false;
    game.goodNoteHit(n);
    var s = game.playerStrums.members[n.noteData];
    if (s != null) s.resetAnim = Conductor.stepCrochet * 1.25 / 1000;
}

function gxRelease(lane) {
    var l = Std.int(lane);
    var best = null;
    for (n in game.notes.members) {
        if (n != null && n.alive && n.noteType == 'GalaxyRelease' && n.mustPress && n.noteData == l && !n.wasGoodHit && n.canBeHit) {
            if (best == null || Math.abs(n.strumTime - Conductor.songPosition) < Math.abs(best.strumTime - Conductor.songPosition)) best = n;
        }
    }
    if (best == null) return false;
    gxHit(best);
    return true;
}

var gxPending = [];
function gxQueueFront(i) {
    var n = game.notes.members[Std.int(i)];
    if (n != null) gxPending.push(n);
    return true;
}
function gxFlushFront() {
    for (n in gxPending) {
        if (game.notes.members.indexOf(n) >= 0) {
            game.notes.remove(n, true);
            game.notes.insert(game.notes.members.length, n);
        }
    }
    gxPending = [];
    return true;
}

function gxBot() {
    var due = [];
    for (n in game.notes.members) {
        if (n != null && n.alive && n.noteType == 'GalaxyRelease' && n.mustPress && !n.wasGoodHit && n.strumTime <= Conductor.songPosition) due.push(n);
    }
    for (n in due) gxHit(n);
    return due.length;
}
]]

local ON = false
local songKey = ''
local hxReady = nil
local syncCsv, relCsv = ',', ''
local nSync, nRel = 0, 0
local pendingFront = false

local function loadHx()
    if hxReady == nil then
        runHaxeCode(HX)
        hxReady = (runHaxeFunction('gxPing', {}) == true)
    end
    return hxReady
end

function onCreate()
    songKey = string.lower(songName or '')
    if songKey == 'galaxymenu' then return end
    ON = galaxySongs[songKey] == true
    if ON then
        setPropertyFromClass('states.PlayState', 'SONG.arrowSkin', SKIN)
        setPropertyFromClass('states.PlayState', 'SONG.splashSkin', SPLASH)
        setPropertyFromClass('states.PlayState', 'SONG.disableNoteRGB', true)
    end

    local raw = readChart()
    if raw == nil then return end
    local okJ, data = pcall(json.decode, raw)
    if not okJ or type(data) ~= 'table' then return end
    local chart = data.song
    if type(chart) ~= 'table' then chart = data end
    if type(chart.notes) ~= 'table' then return end
    if type(chart.format) == 'string' and chart.format:sub(1, 8) == 'psych_v1' then return end

    local okP, list = pcall(buildPlan, chart)
    if not okP or not loadHx() then return end

    local csv = remapCsv(list)
    if csv ~= '' then runHaxeFunction('gxRemap', {csv}) end

    if ON then
        local keys, rels = analyze(list)
        nSync, nRel = #keys, #rels
        syncCsv = ',' .. table.concat(keys, ',') .. ','
        relCsv = table.concat(rels, ';')
    end
end

function onCreatePost()
    if not ON then return end
    if not loadHx() then
        ON = false
        return
    end
    if nSync > 0 then runHaxeFunction('gxApplySync', {syncCsv}) end
    if nRel > 0 then runHaxeFunction('gxAddRelease', {relCsv}) end
end

function onCountdownStarted()
    if not ON or not ORIGINAL[songKey] then return end
    for i = 0, 7 do
        setPropertyFromGroup('strumLineNotes', i, 'x', 50 + 112 * (i % 4) + (i >= 4 and 640 or 0))
        setPropertyFromGroup('strumLineNotes', i, 'y', downscroll and 550 or 50)
    end
end

function onKeyRelease(key)
    if ON and nRel > 0 then runHaxeFunction('gxRelease', {key}) end
end

function onSpawnNote(membersIndex, noteData, noteType)
    if ON and noteType == 'GalaxyRelease' then
        runHaxeFunction('gxQueueFront', {membersIndex})
        pendingFront = true
    end
end

function onUpdatePost()
    if not ON then return end
    if pendingFront then
        runHaxeFunction('gxFlushFront', {})
        pendingFront = false
    end
    if nRel > 0 and botPlay then runHaxeFunction('gxBot', {}) end
end
