local SLOW = {{12387, 24581}, {38709, 41613}, {84387, 84968}, {85935, 86517}, {99096, 111291}}
local FAST = {{37161, 38517}, {41806, 43162}}
local BRAKE = {
    {43354, 49355, nil},
    {74322, 77226, nil},
    {77419, 78774, false},
    {78967, 80323, true},
}

local HX = [[
function gxNoteIds() {
    var out = [];
    for (o in game.notes.members) out.push(o == null ? -1 : o.ID);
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
            if (c == 10) o.multSpeed = v;
        }
        k += 4;
    }
    return true;
}
]]

local HXOK = false
local IDS = nil
local PUT, putN = {}, 0
local PUTF = {[10] = 'multSpeed'}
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

local ON = false
local chartSpeed = 1.6
local BRAKES = {}
local nextId = 700000

local function inside(t, w) return t > w[1] and t < w[2] end

local function inBrake(t)
    for index, w in ipairs(BRAKE) do
        if inside(t, w) then return true end
    end
    return false
end

local function category(t, sus, must)
    for index, w in ipairs(SLOW) do
        if inside(t, w) then return 'slow' end
    end
    if not sus and t > 49548 and t < 74232 then
        local idx = math.floor((t - 49548.387096774226) / 193.548387097 + 0.5)
        if idx % 2 == 1 then return 'slow' end
    end
    local ti = math.floor(t)
    if ti == 81677 or ti == 83225 then return 'slow' end
    for index, w in ipairs(FAST) do
        if inside(t, w) then return 'fast' end
    end
    for index, w in ipairs(BRAKE) do
        if inside(t, w) and (w[3] == nil or w[3] == must) then return 'brake' end
    end
    return nil
end

local function brakeMult(dt)
    if dt >= 0 then return 1 end
    local m = 2 * (-dt) / (1000 * chartSpeed)
    if m < 0.02 then m = 0.02 end
    return m
end

function onCreatePost()
    local sp = getPropertyFromClass('states.PlayState', 'SONG.speed')
    if type(sp) == 'number' and sp > 0 then chartSpeed = sp end
    runHaxeCode(HX)
    HXOK = type(runHaxeFunction('gxNoteIds', {})) == 'table'
    ON = true
end

function onSpawnNote(i, noteData, noteType, isSustainNote, strumTime)
    if not ON then return end
    local must = nil
    if inBrake(strumTime) then must = getPropertyFromGroup('notes', i, 'mustPress') == true end
    local c = category(strumTime, isSustainNote, must)
    if c == 'slow' then
        setPropertyFromGroup('notes', i, 'multSpeed', 0.8 / chartSpeed)
    elseif c == 'fast' then
        setPropertyFromGroup('notes', i, 'multSpeed', 2 / chartSpeed)
    elseif c == 'brake' then
        local m = brakeMult(getSongPosition() - strumTime)
        setPropertyFromGroup('notes', i, 'multSpeed', m)
        nextId = nextId + 1
        setPropertyFromGroup('notes', i, 'ID', nextId)
        BRAKES[nextId] = {t = strumTime, m = m}
    end
end

local function brakeNear(pos)
    for index, w in ipairs(BRAKE) do
        if pos > w[1] - 4000 and pos < w[2] + 1000 then return true end
    end
    return false
end

function onUpdate(elapsed)
    if not ON then return end
    local pos = getSongPosition()
    if not brakeNear(pos) then return end
    readIds()
    PUT, putN = {}, 0
    for i = 0, noteCount() - 1 do
        local b = BRAKES[noteId(i)]
        if b then
            local m = brakeMult(pos - b.t)
            if math.abs(b.m - m) > 1e-4 then
                qset(0, i, 10, m)
                b.m = m
            end
        end
    end
    qflush()
end
