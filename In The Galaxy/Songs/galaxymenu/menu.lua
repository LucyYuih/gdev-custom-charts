local BEAT = 60 / 140
local SAVE = 'galaxyMenuV3'
local MUSIC = 'galaxymenu/freakyMenu'

local menuBg = '4096'

local selectTime = 2
local flickRate = 0.08

local MOBILE = false
local screen = 'none'
local clock = 0
local introT0 = 0
local introBeatDone = 0
local titleBeat = -1
local lineCount = 0
local wacky = {}

local HX = [[
import backend.Song;
import backend.Difficulty;
import backend.Highscore;
import backend.MusicBeatState;
import backend.Mods;
import states.CreditsState;
import states.MainMenuState;
import options.OptionsState;

var gxModDir = Mods.currentModDirectory;
var gxCreditsOpen = false;
var gxT = [];
var gxList = [];
var gxIcons = [];

function gxMouse(v) { FlxG.mouse.visible = v; return true; }

function gxText(id, y, text) {
    var a = new Alphabet(0, y, text, true);
    a.x = (1280 - a.width) / 2;
    a.cameras = [game.camHUD];
    game.add(a);
    gxT.push(a);
    return true;
}
function gxKillAll() {
    for (a in gxT) { game.remove(a, true); a.destroy(); }
    gxT = [];
    return true;
}

function gxListMake(namesCsv, iconsCsv) {
    gxListKill();
    var names = namesCsv.split(',');
    var icons = iconsCsv.split(',');
    for (i in 0...names.length) {
        var a = new Alphabet(90, 320, names[i], true);
        a.isMenuItem = true;
        a.targetY = i;
        a.cameras = [game.camHUD];
        a.snapToPosition();
        game.add(a);
        gxList.push(a);
        var ic = new FlxSprite(0, 0).loadGraphic(Paths.image('galaxymenu/icons/' + icons[i]));
        ic.cameras = [game.camHUD];
        game.add(ic);
        gxIcons.push(ic);
    }
    return true;
}
function gxListSelect(sel) {
    var s = Std.int(sel);
    for (i in 0...gxList.length) {
        gxList[i].targetY = i - s;
        gxList[i].alpha = (i == s) ? 1 : 0.6;
        gxIcons[i].alpha = gxList[i].alpha;
    }
    return true;
}
function gxListUpdate() {
    for (i in 0...gxList.length) {
        gxIcons[i].x = gxList[i].x + gxList[i].width + 10;
        gxIcons[i].y = gxList[i].y - 30;
    }
    return true;
}
var gxStarSpr = [];
var gxStarData = [];

function gxStarReset(i, z) {
    var d = gxStarData[i];
    d[0] = FlxG.random.float(0, 1280);
    d[1] = FlxG.random.float(0, 720);
    d[2] = z;
}
function gxStarsMake(n) {
    for (i in 0...Std.int(n)) {
        var star = new FlxSprite(-10, -10).makeGraphic(5, 5, 0xFFFFFFFF);
        star.cameras = [game.camHUD];
        star.visible = false;
        game.add(star);
        gxStarSpr.push(star);
        gxStarData.push([0.0, 0.0, 0.0]);
        gxStarReset(i, FlxG.random.float(20, 1000));
    }
    return true;
}
function gxStars(speed, show) {
    for (i in 0...gxStarSpr.length) {
        var d = gxStarData[i];
        d[2] -= speed;
        if (d[2] <= 1) gxStarReset(i, 1000);
        var x = 640 + ((d[0] - 640) / d[2]) * 200;
        var y = 360 + ((d[1] - 360) / d[2]) * 200;
        var star = gxStarSpr[i];
        star.visible = show && x > -5 && x < 1285 && y > -5 && y < 725;
        if (star.visible) star.setPosition(x, y);
    }
    return true;
}
function gxRemember(kind, song, fd, week, sd) {
    FlxG.save.data.galaxyLast = kind + ',' + Std.int(song) + ',' + Std.int(fd) + ',' + Std.int(week) + ',' + Std.int(sd);
    FlxG.save.flush();
    return true;
}
function gxTakeReturn() {
    var r = FlxG.save.data.galaxyReturn;
    if (r == null || r == '') return '';
    FlxG.save.data.galaxyReturn = '';
    FlxG.save.flush();
    var last = FlxG.save.data.galaxyLast;
    if (last == null) last = r + ',1,2,1,2';
    var parts = last.split(',');
    parts[0] = r;
    return parts.join(',');
}

function gxListFlick(i, v) {
    var k = Std.int(i);
    if (k >= 0 && k < gxList.length) { gxList[k].visible = v; gxIcons[k].visible = v; }
    return true;
}
function gxListKill() {
    for (a in gxList) { game.remove(a, true); a.destroy(); }
    for (ic in gxIcons) { game.remove(ic, true); ic.destroy(); }
    gxList = [];
    gxIcons = [];
    return true;
}

function gxScore(song, diff) { return Highscore.getScore(song, Std.int(diff)); }

function gxPlay(csv, diff, story) {
    var list = csv.split(',');
    var d = Std.int(diff);
    var suf = '';
    if (d == 0) suf = '-easy';
    if (d == 2) suf = '-hard';
    var old = PlayState.SONG;
    try {
        Difficulty.resetList();
        Song.loadFromJson(list[0] + suf, list[0]);
    } catch (e:Dynamic) {
        PlayState.SONG = old;
        return false;
    }
    if (PlayState.SONG == null) {
        PlayState.SONG = old;
        return false;
    }
    PlayState.storyPlaylist = list;
    PlayState.isStoryMode = story;
    PlayState.storyDifficulty = d;
    PlayState.campaignScore = 0;
    PlayState.campaignMisses = 0;
    PlayState.seenCutscene = false;
    FlxG.mouse.visible = false;
    return true;
}

function gxOptions() {
    FlxG.mouse.visible = false;
    if (FlxG.sound.music != null) FlxG.sound.music.stop();
    OptionsState.onPlayState = true;
    MusicBeatState.switchState(new OptionsState());
    return true;
}
function gxCreditsBack() {
    try {
        var nxt = FlxG.game._nextState;
        if (Std.isOfType(nxt, CreditsState)) return;
        FlxG.signals.preStateSwitch.remove(gxCreditsBack);
        if (!gxCreditsOpen) return;
        gxCreditsOpen = false;
        if (!Std.isOfType(FlxG.game._state, CreditsState) || !Std.isOfType(nxt, MainMenuState)) return;
        if (gxModDir != null && gxModDir != '') Mods.currentModDirectory = gxModDir;
        Song.loadFromJson('galaxymenu', 'galaxymenu');
        PlayState.isStoryMode = false;
        PlayState.storyDifficulty = 1;
        PlayState.seenCutscene = false;
        FlxG.game._nextState = new PlayState();
    } catch (e:Dynamic) {}
}
function gxCredits() {
    FlxG.mouse.visible = false;
    gxCreditsOpen = true;
    FlxG.signals.preStateSwitch.add(gxCreditsBack);
    MusicBeatState.switchState(new CreditsState());
    return true;
}
]]

local WACKY = {
    {'dfjk', 'worst way to play this game'},
    {'fnf in real dancing machine', 'interesting'},
    {'support me', 'click donate'},
    {'kastimagina', 'is fourteen now'},
    {'thundia', 'best waifu'},
    {'big thanks for', 'artists'},
    {'galaxy engine', 'the best one'},
}

local MENU = {'story mode', 'freeplay', 'options', 'donate'}
local menuX = {461, 483, 503, 513}
local menuY = {247, 309, 376, 453}
local OBJECTS = {
    {58, 207, 189, 332, 'DJ'},
    {297, 154, 360, 233, 'warn'},
    {1039, 361, 1168, 417, 'switch'},
    {7, 383, 250, 543, 'steer'},
    {1, 34, 155, 257, 'allen doll'},
}

local WEEKS = {
    {name = '', char = 'gf', songs = {'tutorial'},
     desc = 'Tutorial is here, as always'},
    {name = 'Kastimagina Ya', char = 'kastimagina', songs = {'galaxy', 'game', 'kastimagina'},
     desc = 'Kastimagina is a 14-year-old Taiwanese genius engineer and language speaker, she took Boyfriend and Girlfriend to a space trip suddenly, what is her purpose?'},
    {name = 'Kalisa', char = 'kalisa', songs = {'cona', 'underworld', 'cyber'},
     desc = 'All of the nice boys who confess their love to her soon find themselves "graduated" to the next world. Massive damage against Angels. (Area Attack)\nWhy is she here tho?'},
    {name = '???', char = 'unknown', songs = {'newton', 'destiny', 'peace'},
     desc = "She's an alien which is not in our knowledge, we just meet her in accident. Will we meet again?"},
}

local SONGS = {
    {name = 'Tutorial', icon = 'gf', week = 1},
    {name = 'Galaxy', icon = 'kastimagina', week = 2},
    {name = 'Game', icon = 'kastimagina', week = 2},
    {name = 'Kastimagina', icon = 'kastimagina', week = 2},
    {name = 'Familanna', icon = 'kastimagina', week = 2, only = 1},
    {name = 'Cona', icon = 'kalisa', week = 3},
    {name = 'Underworld', icon = 'kalisa', week = 3},
    {name = 'Cyber', icon = 'kalisa', week = 3},
    {name = 'Newton', icon = 'unknown', week = 4},
    {name = 'Destiny', icon = 'unknown', week = 4},
    {name = 'Peace', icon = 'unknown', week = 4},
}
local fpColors = {'9271FD', '1ADBDF', 'FFD101', 'C262E3'}

local DIFFS = {'EASY', 'NORMAL', 'HARD'}
local diffAnim = {'easy', 'normal', 'hard'}
local diffOff = {20, 70, 20}
local menuW = {328, 290, 242, 221}
local menuH = {42, 44, 50, 48}

local function sprite(tag, img, x, y)
    makeLuaSprite(tag, img, x, y)
    setObjectCamera(tag, 'hud')
    addLuaSprite(tag, true)
end

local function animSprite(tag, img, x, y)
    makeAnimatedLuaSprite(tag, img, x, y)
    setObjectCamera(tag, 'hud')
    addLuaSprite(tag, true)
end

local function text(tag, str, width, x, y, font, size, color)
    makeLuaText(tag, str, width, x, y)
    setTextFont(tag, font)
    setTextSize(tag, size)
    setTextColor(tag, color)
    addLuaText(tag)
end

local function show(tags, v)
    for index, t in ipairs(tags) do setProperty(t .. '.visible', v) end
end

local function quadOut(t)
    if t > 1 then t = 1 end
    return 1 - (1 - t) * (1 - t)
end

local function musicBeat()
    local t = getPropertyFromClass('flixel.FlxG', 'sound.music.time')
    if t == nil then t = 0 end
    return math.floor(t / 1000 / BEAT)
end

local function clicked() return mouseClicked('left') end
local function mouseIn(x0, y0, x1, y1)
    local mx, my = getMouseX('hud'), getMouseY('hud')
    return mx >= x0 and mx <= x1 and my >= y0 and my <= y1
end
local function tapped() return clicked() or keyJustPressed('accept') end
local function backPressed()
    if keyJustPressed('back') then return true end
    return MOBILE and clicked() and mouseIn(0, 0, 240, 90)
end

local function showBack()
    setProperty('gxBack.visible', MOBILE)
end
local function hideBack()
    setProperty('gxBack.visible', false)
end

local trans = nil

local function goTo(fn)
    if trans ~= nil then return false end
    trans = {phase = 'out', t = 0, fn = fn}
    screen = 'busy'
    setProperty('gxTrans.y', -1080)
    setProperty('gxTrans.visible', true)
    return true
end

local function revealFromBlack()
    trans = {phase = 'in', t = 0}
    setProperty('gxTrans.y', 0)
    setProperty('gxTrans.visible', true)
end

local function updateTrans(elapsed)
    if trans == nil then return end
    trans.t = trans.t + elapsed
    if trans.phase == 'out' then
        local p = trans.t / 0.7
        if p > 1 then p = 1 end
        setProperty('gxTrans.y', -1080 + 1080 * p)
        if p >= 1 then
            local fn = trans.fn
            trans = {phase = 'in', t = 0}
            fn()
        end
    else
        local p = trans.t / 1.0
        if p > 1 then p = 1 end
        setProperty('gxTrans.y', -1080 * p)
        if p >= 1 then
            setProperty('gxTrans.visible', false)
            trans = nil
        end
    end
end

local launch = nil

local function startLaunch(kind, item)
    playSound('confirmMenu')
    hideBack()
    screen = 'busy'
    launch = {kind = kind, item = item, t = 0, phase = 'wait', lit = true}
end

local function flickLaunch()
    local lit = math.floor(launch.t / flickRate) % 2 == 0
    if lit == launch.lit then return end
    launch.lit = lit
    if launch.kind == 'free' then runHaxeFunction('gxListFlick', {launch.item, lit})
    else setProperty('gxTabS.visible', lit) end
end

local launchFailed

local function coolText(lines)
    for index, str in ipairs(lines) do
        runHaxeFunction('gxText', {'c' .. lineCount, 200 + lineCount * 60, str})
        lineCount = lineCount + 1
    end
end

local function clearText()
    runHaxeFunction('gxKillAll', {})
    lineCount = 0
end

local enterTitle, enterMain, enterStory, enterFreeplay

local function skipIntro()
    clearText()
    setProperty('gxNG.visible', false)
    setProperty('gxIntroBG.visible', false)
    setDataFromSave(SAVE, 'seenIntro', true)
    flushSaveData(SAVE)
    cameraFlash('other', 'FFFFFF', 4, true)
    enterTitle()
end

local function introBeat(b)
    if b == 1 then coolText({'ninjamuffin99', 'phantomArcade', 'kawaisprite', 'evilsk8er'})
    elseif b == 8 then coolText({'original game'})
    elseif b == 14 then clearText()
    elseif b == 16 then coolText({'Galaxy Engine', 'by'})
    elseif b == 24 then coolText({'Allen'}); setProperty('gxNG.visible', true)
    elseif b == 31 then clearText(); setProperty('gxNG.visible', false)
    elseif b == 32 then clearText(); coolText({'code'})
    elseif b == 34 then coolText({'Allen'})
    elseif b == 36 then clearText(); coolText({'music'})
    elseif b == 38 then coolText({'Allen'})
    elseif b == 40 then clearText(); coolText({'art'})
    elseif b == 42 then coolText({'neonfovii', 'cana lee', 'A tang', 'magolor', 'sintaro'})
    elseif b == 44 then clearText(); coolText({'story'})
    elseif b == 46 then coolText({'Allen'})
    elseif b == 48 then clearText(); coolText({wacky[1]})
    elseif b == 52 then coolText({wacky[2]})
    elseif b == 56 then clearText(); coolText({'Friday'})
    elseif b == 58 then coolText({'Night'})
    elseif b == 60 then coolText({'Funkin'})
    elseif b == 62 then coolText({'in the galaxy'})
    end
end

local function startIntro()
    wacky = WACKY[getRandomInt(1, #WACKY)]
    setProperty('gxIntroBG.visible', true)
    introT0 = clock
    introBeatDone = 0
    screen = 'intro'
end

local function updateIntro()
    local b = math.floor((clock - introT0) / BEAT)
    while introBeatDone < b do
        introBeatDone = introBeatDone + 1
        if introBeatDone >= 64 then
            skipIntro()
            return
        end
        introBeat(introBeatDone)
    end
    if clock - introT0 > 0.3 and tapped() then skipIntro() end
end

local titleTags = {'gxLogo', 'gxPress'}

enterTitle = function()
    show(titleTags, true)
    hideBack()
    playAnim('gxPress', 'idle', true)
    screen = 'title'
end

local function updateTitle()
    local b = musicBeat()
    if b ~= titleBeat then
        titleBeat = b
        playAnim('gxLogo', 'bump', true)
    end
    if keyJustPressed('back') then
        screen = 'busy'
        runHaxeFunction('gxMouse', {false})
        exitSong(false)
    elseif tapped() then
        playAnim('gxPress', 'press', true)
        cameraFlash('other', 'FFFFFF', 1, true)
        playSound('confirmMenu', 0.7)
        screen = 'busy'
        runTimer('gxTitleToMain', 2)
    end
end

local mainMade = false
local curMain = 1
local conf = nil
local back = nil
local objT = nil
local objGrow = 1
local lastMX, lastMY = 0, 0

local function objectAt(mx, my)
    for index, o in ipairs(OBJECTS) do
        if mx > o[1] and mx < o[3] and my > o[2] and my < o[4] then return o[5] end
    end
    return nil
end

local function showObject(name, mx, my)
    loadGraphic('gxObjBox', 'galaxymenu/menuobject/' .. name)
    local w = getProperty('gxObjBox.frameWidth') or 360
    local right = mx + 10 + w > 1280
    setProperty('gxObjBox.origin.x', right and w or 0)
    setProperty('gxObjBox.origin.y', 0)
    setProperty('gxObjBox.x', right and (mx - 10 - w) or (mx + 10))
    setProperty('gxObjBox.y', my + 10)
    setProperty('gxObjBox.alpha', 1)
    setProperty('gxObjBox.visible', true)
    objGrow = 0
    objT = 0
end

local function hideObject()
    objT = nil
    setProperty('gxObjBox.visible', false)
end

local function updateObject(elapsed)
    if objT == nil then return end
    local step = 0.05 * elapsed * 60
    objT = objT + elapsed
    if objGrow < 1 then
        objGrow = math.min(1, objGrow + step)
        setProperty('gxObjBox.scale.x', objGrow)
        setProperty('gxObjBox.scale.y', objGrow)
    elseif objT >= 10 then
        local a = (getProperty('gxObjBox.alpha') or 0) - step
        if a <= 0 then hideObject() else setProperty('gxObjBox.alpha', a) end
    end
end

local bgIslands = {{1072, 0, 116, 182}, {74, 92, 60, 52}, {326, 146, 32, 28}, {12, 164, 296, 370}, {684, 166, 290, 16}, {318, 210, 724, 318}, {1050, 216, 188, 72}, {1046, 344, 214, 180}}

local function setMenuBG(s, a)
    if menuBg == '4096' then
        setProperty('gxMenuBG.scale.x', (1280 / 704) * s)
        setProperty('gxMenuBG.scale.y', (1280 / 704) * s)
        setProperty('gxMenuBG.alpha', a)
        return
    end
    setProperty('gxMenuBG.scale.x', s)
    setProperty('gxMenuBG.scale.y', s)
    setProperty('gxMenuBG.alpha', a)
    for k, b in ipairs(bgIslands) do
        local tag = 'gxBGi' .. k
        local w, h = b[3] / 2, b[4] / 2
        setProperty(tag .. '.scale.x', 2 * s)
        setProperty(tag .. '.scale.y', 2 * s)
        setProperty(tag .. '.x', 640 + (b[1] - 640) * s - w / 2 + w * s)
        setProperty(tag .. '.y', 360 + (b[2] - 360) * s - h / 2 + h * s)
        setProperty(tag .. '.alpha', a)
    end
end

local function mainHighlight()
    for i = 1, #MENU do
        if i == curMain then playAnim('gxOpt' .. i, 'selected', true)
        else playAnim('gxOpt' .. i, 'idle', true) end
    end
end

local function makeMain()
    if menuBg == '4096' then
        animSprite('gxMenuBG', 'galaxymenu/menuBG 4096', 288, 162)
        addAnimationByPrefix('gxMenuBG', 'anim', 'animation', 24, true)
        playAnim('gxMenuBG', 'anim', true)
    else
        sprite('gxMenuBG', 'galaxymenu/menuBG base', 0, 0)
        for k = 1, #bgIslands do
            local tag = 'gxBGi' .. k
            animSprite(tag, 'galaxymenu/menuBG anim', 0, 0)
            addAnimationByPrefix(tag, 'anim', 'isl' .. (k - 1) .. '_', 24, true)
            playAnim(tag, 'anim', true)
        end
    end
    setMenuBG(1, 1)
    for i = 1, #MENU do
        local tag = 'gxOpt' .. i
        animSprite(tag, 'galaxymenu/FNF main menu assets', menuX[i], menuY[i])
        addAnimationByPrefix(tag, 'idle', MENU[i] .. ' basic', 24, true)
        addAnimationByPrefix(tag, 'selected', MENU[i] .. ' white', 24, true)
    end
    text('gxVersion', 'In the Galaxy v3', 0, 5, 698, 'vcr.ttf', 16, 'FFFFFF')
    sprite('gxObjBox', 'galaxymenu/menuobject/switch', 0, 0)
    setProperty('gxObjBox.visible', false)
    mainMade = true
end

local function mainTags()
    local t = {'gxMenuBG', 'gxVersion'}
    if menuBg ~= '4096' then
        for k = 1, #bgIslands do t[#t + 1] = 'gxBGi' .. k end
    end
    for i = 1, #MENU do t[#t + 1] = 'gxOpt' .. i end
    return t
end

enterMain = function(fromSub)
    show(titleTags, false)
    if not mainMade then makeMain() end
    show(mainTags(), true)
    for i = 1, #MENU do setProperty('gxOpt' .. i .. '.alpha', 1) end
    setMenuBG(1, 1)
    mainHighlight()
    hideObject()
    showBack()
    if fromSub then
        back = {t = 0}
        setMenuBG(3, 0)
        for i = 1, #MENU do setProperty('gxOpt' .. i .. '.alpha', 0) end
        screen = 'busy'
    else
        screen = 'main'
    end
end

local function mainConfirm()
    playSound('confirmMenu')
    hideBack()
    setProperty('gxVersion.visible', false)
    hideObject()
    for i = 1, #MENU do
        if i ~= curMain then doTweenAlpha('gxOptFade' .. i, 'gxOpt' .. i, 0, 0.4, 'quadOut') end
    end
    conf = {t = 0}
    screen = 'busy'
end

local function moveMain(d)
    curMain = curMain + d
    if curMain < 1 then curMain = #MENU end
    if curMain > #MENU then curMain = 1 end
    playSound('scrollMenu')
    mainHighlight()
end

local function mainToTitle()
    if trans ~= nil then return end
    playSound('cancelMenu')
    hideObject()
    goTo(function()
        show(mainTags(), false)
        enterTitle()
    end)
end

local function menuItemAt(mx, my)
    for i = 1, #MENU do
        if mouseIn(menuX[i] - 20, menuY[i] - 12, menuX[i] + menuW[i] + 20, menuY[i] + menuH[i] + 12) then return i end
    end
    return nil
end

local function updateMain(elapsed)
    local mx, my = getMouseX('hud'), getMouseY('hud')
    local moved = mx ~= lastMX or my ~= lastMY
    lastMX, lastMY = mx, my
    updateObject(elapsed)
    if not MOBILE and moved then
        local i = menuItemAt(mx, my)
        if i ~= nil and i ~= curMain then moveMain(i - curMain) end
    end
    if keyJustPressed('ui_up') then moveMain(-1)
    elseif keyJustPressed('ui_down') then moveMain(1)
    elseif keyJustPressed('accept') then mainConfirm()
    elseif backPressed() then mainToTitle()
    elseif clicked() then
        local name = objectAt(mx, my)
        if name ~= nil then showObject(name, mx, my)
        elseif objT ~= nil and objT < 10 then objT = 10 end
        local i = menuItemAt(mx, my)
        if i ~= nil then
            if i == curMain then mainConfirm() else moveMain(i - curMain) end
        end
    end
end

local function updateMainAnims(elapsed)
    if conf ~= nil then
        conf.t = conf.t + elapsed
        local sel = 'gxOpt' .. curMain
        if conf.t < 1 then
            setProperty(sel .. '.visible', math.floor(conf.t / 0.06) % 2 == 0)
        else
            setProperty(sel .. '.visible', false)
            if conf.t < 2.2 then
                setMenuBG(1 + 2 * quadOut((conf.t - 1) / 1.2), 1)
            elseif conf.t < 2.4 then
                setMenuBG(3, 1 - (conf.t - 2.2) / 0.2)
            else
                conf = nil
                show(mainTags(), false)
                local choice = MENU[curMain]
                if choice == 'story mode' then enterStory()
                elseif choice == 'freeplay' then revealFromBlack(); enterFreeplay()
                else
                    setDataFromSave(SAVE, 'backToMain', true)
                    flushSaveData(SAVE)
                    if choice == 'options' then runHaxeFunction('gxOptions', {})
                    else runHaxeFunction('gxCredits', {}) end
                end
            end
        end
    end
    if back ~= nil then
        back.t = back.t + elapsed
        if back.t < 0.2 then
            setMenuBG(3, back.t / 0.2)
        else
            setMenuBG(3 - 2 * quadOut((back.t - 0.2) / 1.2), 1)
            if back.t >= 1.4 then
                back = nil
                for i = 1, #MENU do setProperty('gxOpt' .. i .. '.alpha', 1) end
                screen = 'main'
            end
        end
    end
end

local storyMade = false
local storyMid, storyCol = 600, 220
local curWeek = 1
local curDiff = 2
local tabT = nil
local charaInY = 110
local charaBusy = false
local floatT = 0
local storyTags = {'gxTab', 'gxTabS', 'gxChara', 'gxWeekUp', 'gxWeekDown', 'gxArrowL', 'gxArrowR', 'gxDiff',
                    'gxSTitle', 'gxSDesc', 'gxSScore', 'gxSTracks'}

local function weekScore()
    local total = 0
    for index, s in ipairs(WEEKS[curWeek].songs) do
        local sc = runHaxeFunction('gxScore', {s, curDiff - 1})
        if sc ~= nil then total = total + sc end
    end
    return total
end

local function storyTexts()
    local w = WEEKS[curWeek]
    setTextString('gxSTitle', string.upper(w.name))
    setTextString('gxSDesc', w.desc)
    setTextString('gxSScore', 'WEEK SCORE\n' .. weekScore())
    local tracks = 'TRACKS\n'
    for index, s in ipairs(w.songs) do tracks = tracks .. '\n' .. string.upper(s) end
    setTextString('gxSTracks', tracks)
    setProperty('gxWeekUp.alpha', (curWeek > 1) and 1 or 0)
    setProperty('gxWeekDown.alpha', (curWeek < #WEEKS) and 1 or 0)
end

local function storyDiff()
    playAnim('gxDiff', diffAnim[curDiff], true)
    setProperty('gxDiff.x', 880 - diffOff[curDiff])
    setProperty('gxDiff.y', 535)
    setProperty('gxDiff.alpha', 0)
    doTweenY('gxDiffY', 'gxDiff', 565, 0.07)
    doTweenAlpha('gxDiffA', 'gxDiff', 1, 0.07)
    setTextString('gxSScore', 'WEEK SCORE\n' .. weekScore())
end

local function weekMusic()
    playMusic('galaxymenu/cht/' .. WEEKS[curWeek].char, 0, true)
    soundFadeIn('', 0.2, 0, 0.7)
end

local function makeStory()
    sprite('gxTab', 'galaxymenu/tab', 80, 45)
    sprite('gxTabS', 'galaxymenu/tab s', 80, 45)
    sprite('gxChara', 'galaxymenu/story/' .. WEEKS[curWeek].char, 60, 60)
    setProperty('gxChara.scale.x', 0.8)
    setProperty('gxChara.scale.y', 0.8)

    animSprite('gxWeekUp', 'galaxymenu/campaign menu UI assets', 0, 60)
    addAnimationByPrefix('gxWeekUp', 'idle', 'weekUP', 24, true)
    playAnim('gxWeekUp', 'idle', true)
    screenCenter('gxWeekUp', 'x')
    animSprite('gxWeekDown', 'galaxymenu/campaign menu UI assets', 0, 580)
    addAnimationByPrefix('gxWeekDown', 'idle', 'weekUP', 24, true)
    playAnim('gxWeekDown', 'idle', true)
    setProperty('gxWeekDown.flipY', true)
    setProperty('gxWeekDown.x', getProperty('gxWeekUp.x'))
    local fh = getProperty('gxWeekDown.frameHeight')
    if type(fh) == 'number' and fh > 0 then setProperty('gxWeekDown.y', 656 - fh) end

    animSprite('gxArrowL', 'galaxymenu/campaign menu UI assets', 750, 550)
    addAnimationByPrefix('gxArrowL', 'idle', 'arrow left', 24, true)
    addAnimationByPrefix('gxArrowL', 'press', 'arrow push left', 24, true)
    animSprite('gxDiff', 'galaxymenu/campaign menu UI assets', 880, 565)
    addAnimationByPrefix('gxDiff', 'easy', 'EASY', 24, true)
    addAnimationByPrefix('gxDiff', 'normal', 'NORMAL', 24, true)
    addAnimationByPrefix('gxDiff', 'hard', 'HARD', 24, true)
    animSprite('gxArrowR', 'galaxymenu/campaign menu UI assets', 1126, 550)
    addAnimationByPrefix('gxArrowR', 'idle', 'arrow right', 24, true)
    addAnimationByPrefix('gxArrowR', 'press', 'arrow push right', 24, false)

    text('gxSTitle', '', 560, 648, 80, 'naming.ttf', 60, '00FF00')
    setProperty('gxSTitle.bold', true)
    text('gxSDesc', '', 448, 704, 150, 'naming.ttf', 35, 'FFFFFF')
    local colX = storyMid - storyCol / 2
    text('gxSScore', '', storyCol, colX, 150, 'naming.ttf', 32, 'FF00FF')
    text('gxSTracks', '', storyCol, colX, 400, 'naming.ttf', 32, 'E55777')
    storyMade = true
end

enterStory = function()
    if not storyMade then makeStory() end
    show(storyTags, true)
    setProperty('gxTabS.alpha', 0)
    setProperty('gxTab.scale.x', 0)
    setProperty('gxTab.scale.y', 0)
    tabT = 0
    playAnim('gxArrowL', 'idle', true)
    playAnim('gxArrowR', 'idle', true)
    storyTexts()
    storyDiff()
    weekMusic()
    showBack()
    screen = 'story'
end

local function changeWeek(dir)
    curWeek = curWeek + dir
    if curWeek > #WEEKS then curWeek = 1 end
    if curWeek < 1 then curWeek = #WEEKS end
    playSound('scrollMenu')
    local outY, inY = 110, 10
    if dir > 0 then outY, inY = 10, 110 end
    cancelTween('gxCharaInY')
    cancelTween('gxCharaInA')
    doTweenY('gxCharaOutY', 'gxChara', outY, 0.2)
    doTweenAlpha('gxCharaOutA', 'gxChara', 0, 0.2)
    charaInY = inY
    charaBusy = true
    storyTexts()
    weekMusic()
end

local function changeDiff(dir)
    curDiff = curDiff + dir
    if curDiff > 3 then curDiff = 1 end
    if curDiff < 1 then curDiff = 3 end
    local arrow = 'gxArrowR'
    if dir < 0 then arrow = 'gxArrowL' end
    playAnim(arrow, 'press', true)
    runTimer(arrow .. 'Idle', 0.15)
    playSound('scrollMenu')
    storyDiff()
end

local function selectWeek()
    setProperty('gxWeekUp.visible', false)
    setProperty('gxWeekDown.visible', false)
    setProperty('gxTabS.alpha', 1)
    startLaunch('week')
end

local function leaveStory()
    if trans ~= nil then return end
    playSound('cancelMenu')
    goTo(function()
        show(storyTags, false)
        playMusic(MUSIC, 0.7, true)
        enterMain(true)
    end)
end

local function updateStory(elapsed)
    if tabT ~= nil then
        tabT = tabT + elapsed
        local s = quadOut(tabT / 0.3)
        setProperty('gxTab.scale.x', s)
        setProperty('gxTab.scale.y', s)
        if tabT >= 0.3 then tabT = nil end
    end
    if not charaBusy then
        floatT = floatT + elapsed
        setProperty('gxChara.y', 60 + math.sin(floatT * 1.5) * 5)
    end
    if keyJustPressed('ui_up') then changeWeek(-1)
    elseif keyJustPressed('ui_down') then changeWeek(1)
    elseif keyJustPressed('ui_left') then changeDiff(-1)
    elseif keyJustPressed('ui_right') then changeDiff(1)
    elseif keyJustPressed('accept') then selectWeek()
    elseif backPressed() then leaveStory()
    elseif clicked() then
        if mouseIn(530, 60, 672, 145) then changeWeek(-1)
        elseif mouseIn(530, 575, 672, 660) then changeWeek(1)
        elseif mouseIn(730, 535, 805, 655) then changeDiff(-1)
        elseif mouseIn(1115, 535, 1195, 655) then changeDiff(1)
        elseif mouseIn(805, 535, 1115, 655) then selectWeek()
        end
    end
end

local freeMade = false
local listOn = false
local curSong = 1
local fpDiff = 2
local fpBgX = 890
local freeTags = {'gxFPbg', 'gxFPscoreBG', 'gxFPscore', 'gxFPdiff'}

local function fpFolder(i) return string.lower(SONGS[i].name) end
local function fpDiffNow() return SONGS[curSong].only or fpDiff end

local function fpLayout()
    local sw = getProperty('gxFPscore.width') or 0
    local x = 1280 - sw - 6
    local bgW = 1280 - x + 6
    fpBgX = 1280 - bgW
    setProperty('gxFPscore.x', x)
    setProperty('gxFPscoreBG.scale.x', bgW)
    setProperty('gxFPscoreBG.x', fpBgX)
    setProperty('gxFPdiff.x', 1280 - bgW / 2 - (getProperty('gxFPdiff.width') or 0) / 2)
end

local function fpTexts()
    local d = fpDiffNow()
    local sc = runHaxeFunction('gxScore', {fpFolder(curSong), d - 1})
    if sc == nil then sc = 0 end
    setTextString('gxFPscore', 'PERSONAL BEST: ' .. sc)
    if SONGS[curSong].only then setTextString('gxFPdiff', DIFFS[d])
    else setTextString('gxFPdiff', '< ' .. DIFFS[d] .. ' >') end
    fpLayout()
end

local function fpSelect()
    runHaxeFunction('gxListSelect', {curSong - 1})
    doTweenColor('gxFPcol', 'gxFPbg', fpColors[SONGS[curSong].week], 1, 'linear')
    fpTexts()
end

local function makeFree()
    sprite('gxFPbg', 'galaxymenu/menuDesat', -3, -5)
    makeLuaSprite('gxFPscoreBG', nil, fpBgX, 0)
    makeGraphic('gxFPscoreBG', 1, 66, '000000')
    setObjectCamera('gxFPscoreBG', 'hud')
    addLuaSprite('gxFPscoreBG', true)
    setProperty('gxFPscoreBG.origin.x', 0)
    setProperty('gxFPscoreBG.alpha', 0.6)
    text('gxFPscore', '', 0, 894, 5, 'vcr.ttf', 32, 'FFFFFF')
    text('gxFPdiff', '', 0, 894, 41, 'vcr.ttf', 24, 'FFFFFF')
    freeMade = true
end

enterFreeplay = function()
    if not freeMade then makeFree() end
    show(freeTags, true)
    local names, icons = {}, {}
    for i, s in ipairs(SONGS) do names[i] = s.name; icons[i] = s.icon end
    runHaxeFunction('gxListMake', {table.concat(names, ','), table.concat(icons, ',')})
    listOn = true
    fpSelect()
    showBack()
    screen = 'freeplay'
end

local function moveSong(d)
    curSong = curSong + d
    if curSong < 1 then curSong = #SONGS end
    if curSong > #SONGS then curSong = 1 end
    playSound('scrollMenu', 0.4)
    fpSelect()
end

local function changeFpDiff(d)
    if SONGS[curSong].only then return end
    fpDiff = fpDiff + d
    if fpDiff < 1 then fpDiff = 3 end
    if fpDiff > 3 then fpDiff = 1 end
    playSound('scrollMenu')
    fpTexts()
end

local function leaveFree()
    if trans ~= nil then return end
    playSound('cancelMenu')
    goTo(function()
        listOn = false
        runHaxeFunction('gxListKill', {})
        show(freeTags, false)
        enterMain(true)
    end)
end

local function playFree()
    startLaunch('free', curSong - 1)
end

launchFailed = function()
    local kind = launch.kind
    launch = nil
    if kind == 'free' then
        runHaxeFunction('gxListFlick', {curSong - 1, true})
        setTextString('gxFPdiff', 'NO CHART FOR ' .. DIFFS[fpDiffNow()])
        fpLayout()
        runTimer('gxFPmsg', 1.5)
        showBack()
        screen = 'freeplay'
    else
        setTextString('gxSTracks', 'NO CHART FOR ' .. DIFFS[curDiff])
        runTimer('gxSTmsg', 1.5)
        setProperty('gxTabS.visible', true)
        setProperty('gxTabS.alpha', 0)
        setProperty('gxWeekUp.visible', true)
        setProperty('gxWeekDown.visible', true)
        showBack()
        screen = 'story'
    end
end

local function updateFree()
    if keyJustPressed('ui_up') then moveSong(-1)
    elseif keyJustPressed('ui_down') then moveSong(1)
    elseif keyJustPressed('ui_left') then changeFpDiff(-1)
    elseif keyJustPressed('ui_right') then changeFpDiff(1)
    elseif keyJustPressed('accept') then playFree()
    elseif backPressed() then leaveFree()
    elseif clicked() then
        local mx, my = getMouseX('hud'), getMouseY('hud')
        if mx >= fpBgX and my <= 70 then
            if mx < fpBgX + (1280 - fpBgX) / 2 then changeFpDiff(-1) else changeFpDiff(1) end
        elseif mx < 880 then
            local t = math.floor((my - 355) / 156 + 0.5)
            local target = curSong + t
            if t == 0 then playFree()
            elseif target >= 1 and target <= #SONGS then moveSong(t) end
        end
    end
end

local function play()
    local kind = 'freeplay'
    if launch.kind == 'week' then kind = 'story' end
    runHaxeFunction('gxRemember', {kind, curSong, fpDiff, curWeek, curDiff})
    local ok
    if launch.kind == 'free' then
        ok = runHaxeFunction('gxPlay', {fpFolder(curSong), fpDiffNow() - 1, false})
    else
        ok = runHaxeFunction('gxPlay', {table.concat(WEEKS[curWeek].songs, ','), curDiff - 1, true})
    end
    if ok ~= true or callOnLuas('galaxyLoad', {}) ~= true then
        launchFailed()
        return
    end
    launch.phase = 'loading'
end

local function updateLaunch(elapsed)
    if launch == nil or launch.phase == 'loading' then return end
    launch.t = launch.t + elapsed
    flickLaunch()
    if launch.phase == 'wait' and launch.t >= selectTime and trans == nil then
        launch.phase = 'curtain'
        goTo(play)
    end
end

local started = false

local function clampInt(v, lo, hi, def)
    v = tonumber(v)
    if v == nil then return def end
    v = math.floor(v)
    if v < lo or v > hi then return def end
    return v
end

local function begin()
    started = true
    if not MOBILE then runHaxeFunction('gxMouse', {true}) end
    playMusic(MUSIC, 0, true)
    soundFadeIn('', 4, 0, 0.7)
    local ret = runHaxeFunction('gxTakeReturn', {})
    if type(ret) == 'string' and ret ~= '' then
        local p = {}
        for v in string.gmatch(ret, '[^,]+') do p[#p + 1] = v end
        curSong = clampInt(p[2], 1, #SONGS, 1)
        fpDiff = clampInt(p[3], 1, 3, 2)
        curWeek = clampInt(p[4], 1, #WEEKS, 1)
        curDiff = clampInt(p[5], 1, 3, 2)
        setProperty('gxIntroBG.visible', false)
        if p[1] == 'story' then enterStory() else enterFreeplay() end
        revealFromBlack()
        return
    end
    if getDataFromSave(SAVE, 'backToMain', false) then
        setDataFromSave(SAVE, 'backToMain', false)
        flushSaveData(SAVE)
        setProperty('gxIntroBG.visible', false)
        enterMain(false)
    else
        startIntro()
    end
end

function onCreate()
    MOBILE = (buildTarget == 'android' or buildTarget == 'ios')
    setProperty('skipCountdown', true)
    setProperty('canReset', false)
    initSaveData(SAVE)

    local imgs = {'galaxymenu/FNF main menu assets', 'galaxymenu/tab', 'galaxymenu/tab s',
                  'galaxymenu/campaign menu UI assets', 'galaxymenu/menuDesat'}
    if menuBg == '4096' then
        imgs[#imgs + 1] = 'galaxymenu/menuBG 4096'
    else
        imgs[#imgs + 1] = 'galaxymenu/menuBG base'
        imgs[#imgs + 1] = 'galaxymenu/menuBG anim'
    end
    for index, w in ipairs(WEEKS) do
        imgs[#imgs + 1] = 'galaxymenu/story/' .. w.char
        imgs[#imgs + 1] = 'galaxymenu/icons/' .. w.char
    end
    for index, o in ipairs(OBJECTS) do imgs[#imgs + 1] = 'galaxymenu/menuobject/' .. o[5] end
    for index, img in ipairs(imgs) do precacheImage(img) end
    for index, w in ipairs(WEEKS) do precacheMusic('galaxymenu/cht/' .. w.char) end
    precacheSound('scrollMenu')
    precacheSound('confirmMenu')
    precacheSound('cancelMenu')

    runHaxeCode(HX)

    makeLuaSprite('gxBlack', nil, 0, 0)
    makeGraphic('gxBlack', 1280, 720, '000000')
    setObjectCamera('gxBlack', 'hud')
    addLuaSprite('gxBlack', true)

    runHaxeFunction('gxStarsMake', {70})

    animSprite('gxLogo', 'galaxymenu/logoBumpin', 150, 0)
    addAnimationByPrefix('gxLogo', 'bump', 'logo bumpin', 24, false)
    screenCenter('gxLogo', 'xy')
    animSprite('gxPress', 'galaxymenu/titleEnter small', 150, 576)
    addAnimationByPrefix('gxPress', 'idle', 'Press Enter to Begin', 24, true)
    addAnimationByPrefix('gxPress', 'press', 'ENTER PRESSED', 24, true)
    show(titleTags, false)

    makeLuaSprite('gxIntroBG', nil, 0, 0)
    makeGraphic('gxIntroBG', 1280, 720, '000000')
    setObjectCamera('gxIntroBG', 'hud')
    addLuaSprite('gxIntroBG', true)

    sprite('gxNG', 'galaxymenu/newgrounds logo', 495, 374)
    setProperty('gxNG.scale.x', 0.8)
    setProperty('gxNG.scale.y', 0.8)
    setProperty('gxNG.visible', false)

    text('gxBack', '< BACK', 0, 24, 20, 'vcr.ttf', 36, 'FFFFFF')
    setObjectCamera('gxBack', 'other')
    hideBack()
    makeLuaSprite('gxTrans', 'galaxymenu/trans', 0, -1080)
    setObjectCamera('gxTrans', 'other')
    addLuaSprite('gxTrans', true)
    setProperty('gxTrans.visible', false)
end

function onCreatePost()
    setProperty('camGame.visible', false)
    setProperty('gf.visible', false)
    setProperty('boyfriend.visible', false)
    setProperty('dad.visible', false)
    setProperty('scoreTxt.visible', false)
    setProperty('botplayTxt.visible', false)
    setProperty('timeBar.visible', false)
    setProperty('timeTxt.visible', false)
    setProperty('iconP1.visible', false)
    setProperty('iconP2.visible', false)
    setProperty('healthBar.visible', false)
    setProperty('strumLineNotes.visible', false)
    setProperty('notes.visible', false)
    if MOBILE then
        setProperty('mobileControls.instance.visible', false)
        setProperty('mobileControls.instance.active', false)
    end
end

function onSongStart()
    if not started then begin() end
end

function onPause()
    if keyJustPressed('accept') or keyJustPressed('back') then return Function_Stop end
end

function onUpdatePost(elapsed)
    clock = clock + elapsed
    if not started then
        if clock > 1.5 then begin() end
        return
    end

    runHaxeFunction('gxStars', {elapsed * (screen == 'title' and 60 or 30), screen ~= 'intro' and screen ~= 'freeplay'})

    if screen == 'intro' then updateIntro()
    elseif screen == 'title' then updateTitle()
    elseif screen == 'main' then updateMain(elapsed)
    elseif screen == 'story' then updateStory(elapsed)
    elseif screen == 'freeplay' then updateFree()
    end
    updateMainAnims(elapsed)
    updateTrans(elapsed)
    updateLaunch(elapsed)
    if listOn then runHaxeFunction('gxListUpdate', {}) end
end

function onTweenCompleted(tag)
    if tag == 'gxCharaOutA' then
        loadGraphic('gxChara', 'galaxymenu/story/' .. WEEKS[curWeek].char)
        setProperty('gxChara.y', charaInY)
        doTweenY('gxCharaInY', 'gxChara', 60, 0.2)
        doTweenAlpha('gxCharaInA', 'gxChara', 1, 0.2)
    elseif tag == 'gxCharaInY' then
        charaBusy = false
        floatT = 0
    end
end

function onTimerCompleted(tag)
    if tag == 'gxTitleToMain' then
        goTo(function() enterMain(false) end)
    elseif tag == 'gxArrowLIdle' then
        playAnim('gxArrowL', 'idle', true)
    elseif tag == 'gxArrowRIdle' then
        playAnim('gxArrowR', 'idle', true)
    elseif tag == 'gxFPmsg' then
        fpTexts()
    elseif tag == 'gxSTmsg' then
        storyTexts()
    end
end
