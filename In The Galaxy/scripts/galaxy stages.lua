local SMOOTH = false

local SHIP = {dad = {100, 450}, bf = {770, 450}, gf = {400, 130}}
local SOMEWHERE = {gfChar = 'gf-space', deadChar = 'bf-space-dead', dad = {-200, 132}, bf = {820, 250}, gf = {450, 100}, cam = {200, 0, -200, -100}}
local COR = {gfChar = 'gf-twin', dad = {-70, 300}, bf = {1070, 450}, gf = {400, 130}}

local SONGS = {
    galaxy = {'ship', SHIP},
    game = {'ship', SHIP},
    kastimagina = {'ship', SHIP},
    familanna = {'ship', {dad = {100, 370}, dadScale = 0.95, bf = {770, 450}, gf = {400, 130}}},
    newton = {'somewhere', SOMEWHERE},
    destiny = {'somewhere', SOMEWHERE},
    peace = {'somewhere', SOMEWHERE},
    cona = {'cor', COR},
    underworld = {'cor', COR},
    cyber = {'cor', {gfChar = 'gf-twin', dad = {-70, 300}, bf = {1070, 450}, gf = {400, 130}, cam = {-100, 0, 50, 0}}},
}

local song = ''
local stage = nil
local C = nil

local HXGF = [[
function gxStageGf(name) {
    var old = game.gf;
    if (old == null) return;
    if (old.curCharacter == name) return;
    game.addCharacterToList(name, 2);
    var nw = game.gfMap.get(name);
    if (nw == null || nw == old) return;
    nw.alpha = old.alpha;
    nw.visible = old.visible;
    game.gf = nw;
    game.setOnScripts('gfName', nw.curCharacter);
    PlayState.SONG.gfVersion = name;
    var oldImgs = (old.imageFile == null) ? [] : old.imageFile.split(',');
    game.gfGroup.remove(old, true);
    var used = [];
    for (grp in [game.gfGroup, game.dadGroup, game.boyfriendGroup])
        for (c in grp.members)
            if (c != null && c != old && c.imageFile != null)
                for (s in c.imageFile.split(',')) used.push(StringTools.trim(s));
    old.destroy();
    for (s in oldImgs) {
        var img = StringTools.trim(s);
        if (img == '' || used.indexOf(img) >= 0) continue;
        var key = 'images/' + img + '.png';
        var g = Paths.currentTrackedAssets.get(key);
        if (g == null) continue;
        Paths.currentTrackedAssets.remove(key);
        while (Paths.localTrackedAssets.remove(key)) {}
        try {
            if (g.bitmap != null && g.bitmap.__texture != null) g.bitmap.__texture.dispose();
        } catch (e:Dynamic) {}
        FlxG.bitmap.remove(g);
    }
}
]]

local function stageGf()
    local name = C.gfChar
    if name == nil or gfName == name then return end
    if not checkFileExists('characters/' .. name .. '.json') then return end
    runHaxeCode(HXGF)
    runHaxeFunction('gxStageGf', {name})
end

local function placeChars()
    if C.dad then setProperty('dad.x', C.dad[1]); setProperty('dad.y', C.dad[2]) end
    if C.dadScale then setProperty('dad.scale.x', C.dadScale); setProperty('dad.scale.y', C.dadScale) end
    if C.bf then setProperty('boyfriend.x', C.bf[1]); setProperty('boyfriend.y', C.bf[2]) end
    if C.gf and getProperty('gf.x') ~= nil then setProperty('gf.x', C.gf[1]); setProperty('gf.y', C.gf[2]) end
end

local function originalCamera()
    local cam = C.cam or {0, 0, 0, 0}
    local d0, d1 = getProperty('dad.cameraPosition[0]') or 0, getProperty('dad.cameraPosition[1]') or 0
    local b0, b1 = getProperty('boyfriend.cameraPosition[0]') or 0, getProperty('boyfriend.cameraPosition[1]') or 0
    setProperty('opponentCameraOffset[0]', -d0 + cam[1])
    setProperty('opponentCameraOffset[1]', -d1 + cam[2])
    setProperty('boyfriendCameraOffset[0]', b0 + cam[3])
    setProperty('boyfriendCameraOffset[1]', -b1 + cam[4])
end

local function layer(tag, img, x, y, sx, sy, aa)
    makeLuaSprite(tag, img, x, y)
    setScrollFactor(tag, sx, sy)
    setProperty(tag .. '.antialiasing', (aa == true) or SMOOTH)
    addLuaSprite(tag, false)
end

local function makeShip()
    layer('shipSpace', 'galaxy/stages/ship/space', -600, -300, 0.1, 0.1)
    local OFF = {{305, 287}, {389, 131}, {217, 189}}
    for i = 1, 3 do
        layer('shipStar' .. i, 'galaxy/stages/ship/star' .. i, -600 + OFF[i][1], -360 + OFF[i][2], 0.1, 0.1, true)
        setProperty('shipStar' .. i .. '.visible', i == 1)
    end
    local atlas = (song == 'familanna') and 'galaxy/stages/ship/planets' or 'galaxy/stages/ship/earth'
    makeAnimatedLuaSprite('shipEarth', atlas, -650, -360)
    addAnimationByPrefix('shipEarth', 'bump', 'earth bump', 24, false)
    setScrollFactor('shipEarth', 0.2, 0.2)
    setProperty('shipEarth.antialiasing', true)
    addLuaSprite('shipEarth', false)
    layer('shipWall', 'galaxy/stages/ship/wall', -600, -300, 0.9, 0.9)
    layer('shipFront', 'galaxy/stages/ship/front', -600, -300 + 950, 1, 1)
end

local function makeSomewhere()
    local OFF = {[5] = {5, 41}, [6] = {169, 82}}
    for i = 1, 7 do
        local o = OFF[i] or {0, 0}
        local s = (i - 1) * 0.02
        layer('swBg' .. i, 'galaxy/stages/somewhere/bg' .. i, -600 + o[1], -300 + o[2], s, s)
    end
end

local OVERLAYS = {'conaSkyX', 'conaCityX', 'conaRockX', 'conaGroundX'}
local UFO_X, UFO_Y, UFO_SPEED = 1207, 35, 24

local function makeUfo()
    layer('conaUfo', 'galaxy/stages/cor/ufo', UFO_X, UFO_Y, 0.5, 0.5, true)
    setProperty('conaUfo.velocity.x', -UFO_SPEED)
    setProperty('conaUfo.offset.y', 10)
    startTween('conaUfoBob', 'conaUfo.offset', {y = -10}, math.pi / 2, {type = 'pingpong', ease = 'sineInOut'})
    runTimer('conaUfoLap', 2000 / UFO_SPEED, 0)
end

local function makeCor()
    if song == 'cyber' then
        layer('conaSky', 'galaxy/stages/cor/sky', -600, -300, 0.1, 0.1)
        layer('conaCity', 'galaxy/stages/cor/city', -600, -300, 0.3, 0.3)
        makeUfo()
        layer('conaRock', 'galaxy/stages/cor/rock', -600 + 755, -300 + 2, 0.9, 0.9)
        layer('conaGround', 'galaxy/stages/cor/ground', -600, -300 + 237, 1, 1)
        return
    end
    local fade = (song == 'underworld')
    layer('conaSky', 'galaxy/stages/cor/sky0', -600, -300, 0.1, 0.1)
    if fade then layer('conaSkyX', 'galaxy/stages/cor/sky', -600, -300, 0.1, 0.1) end
    layer('conaCity', 'galaxy/stages/cor/city0', -600, -300 + 619, 0.3, 0.3)
    if fade then layer('conaCityX', 'galaxy/stages/cor/city', -600, -300, 0.3, 0.3) end
    makeUfo()
    layer('conaRock', 'galaxy/stages/cor/rock0', -600 + 538, -300 + 2, 0.9, 0.9)
    if fade then layer('conaRockX', 'galaxy/stages/cor/rock', -600 + 755, -300 + 2, 0.9, 0.9) end
    layer('conaGround', 'galaxy/stages/cor/ground0', -600, -300 + 237, 1, 1)
    if fade then
        layer('conaGroundX', 'galaxy/stages/cor/ground', -600, -300 + 237, 1, 1)
        for index, t in ipairs(OVERLAYS) do setProperty(t .. '.alpha', 0) end
    end
end

function onCreate()
    song = string.lower(songName or '')
    local entry = SONGS[song]
    if entry == nil then return end
    stage, C = entry[1], entry[2]
    stageGf()
    if stage == 'ship' then makeShip()
    elseif stage == 'somewhere' then makeSomewhere()
    else makeCor() end
end

function onCreatePost()
    if stage == nil then return end
    placeChars()
    originalCamera()
    if C.deadChar then setPropertyFromClass('substates.GameOverSubstate', 'characterName', C.deadChar) end
end

function onEvent(name)
    if stage ~= nil and name == 'Change Character' then originalCamera() end
end

function onBeatHit()
    if stage ~= 'ship' then return end
    playAnim('shipEarth', 'bump', true)
    if curBeat % 4 == 0 then
        local any = false
        while not any do
            for i = 1, 3 do
                local v = getRandomBool(50)
                setProperty('shipStar' .. i .. '.visible', v)
                if v then any = true end
            end
        end
    end
end

function onSongStart()
    if song ~= 'underworld' then return end
    for index, t in ipairs(OVERLAYS) do doTweenAlpha(t .. 'Fade', t, 1, 157.78481012658245, 'linear') end
end

function onTimerCompleted(tag)
    if tag ~= 'conaUfoLap' then return end
    setProperty('conaUfo.x', UFO_X)
    setProperty('conaUfo.y', getRandomInt(0, 500) + UFO_Y)
end
