local DARK = {{96, 160}, {256, 384}}

local HX = [[
var live = [];
var spare = [];
var shown = false;

function lowest() {
    var m = game.members;
    var best = m.indexOf(game.gfGroup);
    for (g in [game.dadGroup, game.boyfriendGroup]) {
        var k = m.indexOf(g);
        if (k >= 0 && (best < 0 || k < best)) best = k;
    }
    return best;
}

function park(s) {
    s.visible = false;
    live.remove(s);
    spare.push(s);
}

function uwHexBeat() {
    for (n in 0...FlxG.random.int(1, 8)) {
        var s = spare.pop();
        if (s == null) {
            s = new FlxSprite().loadGraphic(Paths.image('galaxy/uw/hexagon'));
            s.antialiasing = ClientPrefs.data.antialiasing;
            game.insert(lowest(), s);
        }
        s.setPosition(FlxG.random.int(-500, 3000), 1500);
        s.angle = 0;
        s.visible = shown;
        live.push(s);
        FlxTween.tween(s, {y: -300, angle: 720}, 6, {onComplete: function(t) park(s)});
    }
    return true;
}

function uwHexShow(on) {
    shown = on;
    for (s in live) s.visible = on;
    return true;
}
]]

local dark = false
local strumSkin = {}
local origBF, origDad = 'bf', 'kalisa'

local cyberSkin = {[''] = 'galaxy/cyber', ['galaxy/NOTE assets'] = 'galaxy/cyber', ['galaxy/NOTE assets sync'] = 'galaxy/cyber sync'}
local normalSkin = {['galaxy/cyber'] = '', ['galaxy/cyber sync'] = 'galaxy/NOTE assets sync'}
local SPLASH, CYBER_SPLASH = 'galaxy/noteSplashes', 'galaxy/noteSplashes cyber'

local function isDark(beat)
    for index, p in ipairs(DARK) do
        if beat >= p[1] and beat < p[2] then return true end
    end
    return false
end

local function skinNote(i, toCyber, sus)
    if not sus then setPropertyFromGroup('notes', i, 'noteSplashData.texture', toCyber and CYBER_SPLASH or SPLASH) end
    local tex = getPropertyFromGroup('notes', i, 'texture') or ''
    local new
    if toCyber then new = cyberSkin[tex] else new = normalSkin[tex] end
    if new == nil then return end
    setPropertyFromGroup('notes', i, 'texture', new)
    if sus then updateHitboxFromGroup('notes', i) end
end

local function setSkins(toCyber)
    for i = 0, 7 do
        if toCyber and strumSkin[i] == nil then
            local cur = getPropertyFromGroup('strumLineNotes', i, 'texture')
            if type(cur) == 'string' and cur ~= '' and cur ~= 'galaxy/cyber' then strumSkin[i] = cur end
        end
        local tex = strumSkin[i]
        if toCyber then tex = 'galaxy/cyber' end
        if tex ~= nil then setPropertyFromGroup('strumLineNotes', i, 'texture', tex) end
    end
    for i = 0, (getProperty('notes.length') or 0) - 1 do
        skinNote(i, toCyber, getPropertyFromGroup('notes', i, 'isSustainNote') == true)
    end
end

local function swapChar(slot, name)
    local obj = 'boyfriend'
    if slot == 'dad' then obj = 'dad' end
    local ox, oy = getProperty(obj .. '.x'), getProperty(obj .. '.y')
    triggerEvent('Change Character', slot, name)
    if ox ~= nil then
        setProperty(obj .. '.x', ox)
        setProperty(obj .. '.y', oy)
    end
end

local function setDark(on)
    dark = on
    setProperty('uwBlack.visible', on)
    if getProperty('gf.alpha') ~= nil then
        if on then setProperty('gf.alpha', 0) else setProperty('gf.alpha', 1) end
    end
    if on then
        swapChar('bf', 'bf-pur')
        swapChar('dad', 'kalisax')
    else
        swapChar('bf', origBF)
        swapChar('dad', origDad)
    end
    setHealthBarColors('FF0000', '66FF33')
    setSkins(on)
    runHaxeFunction('uwHexShow', {on})
end

function onCreatePost()
    if string.lower(songName or '') ~= 'underworld' then
        close()
        return
    end
    if type(boyfriendName) == 'string' and boyfriendName ~= '' then origBF = boyfriendName end
    if type(dadName) == 'string' and dadName ~= '' then origDad = dadName end
    makeLuaSprite('uwBlack', nil, -1500, -1000)
    makeGraphic('uwBlack', 5000, 3500, '000000')
    addLuaSprite('uwBlack', false)
    setProperty('uwBlack.visible', false)
    addCharacterToList('bf-pur', 'boyfriend')
    addCharacterToList('kalisax', 'dad')
    precacheImage('galaxy/cyber')
    precacheImage('galaxy/cyber sync')
    precacheImage(CYBER_SPLASH)
    precacheImage('galaxy/uw/hexagon')
    runHaxeCode(HX)
end

function onBeatHit()
    runHaxeFunction('uwHexBeat', {})
    local want = isDark(curBeat)
    if want ~= dark then setDark(want) end
end

function onSpawnNote(i, noteData, noteType, isSustainNote, strumTime)
    if dark then skinNote(i, true, isSustainNote) end
end
