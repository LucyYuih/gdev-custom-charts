local galaxySongs = {tutorial = true, galaxy = true, game = true, kastimagina = true, familanna = true,
                      cona = true, underworld = true, cyber = true, newton = true, destiny = true, peace = true}
local ON = false

local HX = [[
import backend.Song;
import backend.Highscore;
import backend.Mods;
import states.FreeplayState;
import states.StoryMenuState;
import states.MainMenuState;

var gxModDir = Mods.currentModDirectory;

function gxPing() { return true; }

function gxFront(tag) {
    var o = getVar(tag);
    if (o == null) return false;
    game.remove(o, true);
    game.insert(game.members.length, o);
    return true;
}

function gxHoldEnd() {
    var m = FlxG.sound.music;
    if (m == null) return false;
    var done = m.onComplete;
    m.onComplete = function() {
        try {
            game.startedCountdown = false;
        } catch (e:Dynamic) {}
        if (done != null) done();
    };
    return true;
}

function gxHudAlpha(a) {
    for (c in FlxG.cameras.list) {
        if (c != game.camGame && c != game.camOther) c.alpha = a;
    }
    return true;
}

function gxScoreUnderIcons() {
    var t = getVar('gxScore');
    var g = game.uiGroup;
    if (t == null || g == null || game.iconP1 == null) return false;
    var i = g.members.indexOf(game.iconP1);
    if (i < 0) return false;
    g.insert(i, t);
    return true;
}
function gxStopMusic() {
    if (FlxG.sound.music != null) { FlxG.sound.music.stop(); FlxG.sound.music.volume = 0; }
    return true;
}
function gxOpenURL(u) { FlxG.openURL(u); return true; }

function gxWeekDone() {
    if (!PlayState.isStoryMode || PlayState.storyPlaylist == null || PlayState.storyPlaylist.length != 1) return 0;
    var s = PlayState.storyPlaylist[0].toLowerCase();
    var w = 0;
    if (s == 'galaxy' || s == 'game' || s == 'kastimagina') w = 1;
    else if (s == 'cona' || s == 'underworld' || s == 'cyber') w = 2;
    else if (s == 'newton' || s == 'destiny' || s == 'peace') w = 3;
    if (w == 1) FlxG.save.data.galaxyWeek1 = true;
    if (w == 2) FlxG.save.data.galaxyWeek2 = true;
    if (w == 3) FlxG.save.data.galaxyWeek3 = true;
    if (w > 0) FlxG.save.flush();
    return w;
}

function gxWeeks() {
    var s = '';
    s += (FlxG.save.data.galaxyWeek1 == true) ? '1' : '0';
    s += (FlxG.save.data.galaxyWeek2 == true) ? '1' : '0';
    s += (FlxG.save.data.galaxyWeek3 == true) ? '1' : '0';
    return s;
}

function gxSongsLeft() {
    if (!PlayState.isStoryMode || PlayState.storyPlaylist == null) return 0;
    return PlayState.storyPlaylist.length;
}

function gxSaveSong() {
    var g = PlayState.instance;
    var old = Highscore.getScore(Song.loadedSongName, PlayState.storyDifficulty);
    var pct = g.ratingPercent;
    if (Math.isNaN(pct)) pct = 0;
    Highscore.saveScore(Song.loadedSongName, g.songScore, PlayState.storyDifficulty, pct);
    return old;
}

function gxDiffSuffix() {
    var d = PlayState.storyDifficulty;
    if (d == 0) return '-easy';
    if (d == 2) return '-hard';
    return '';
}

function gxNextStorySong() {
    var g = PlayState.instance;
    PlayState.campaignScore += g.songScore;
    PlayState.campaignMisses += g.songMisses;
    PlayState.storyPlaylist.remove(PlayState.storyPlaylist[0]);
    if (PlayState.storyPlaylist.length <= 0) return false;
    PlayState.seenCutscene = false;
    try {
        Song.loadFromJson(PlayState.storyPlaylist[0] + gxDiffSuffix(), PlayState.storyPlaylist[0]);
    } catch (e:Dynamic) {
        return false;
    }
    return true;
}

function gxLoadMenu(screen) {
    FlxG.save.data.galaxyReturn = screen;
    FlxG.save.flush();
    if (gxModDir != null && gxModDir != '') Mods.currentModDirectory = gxModDir;
    try {
        Song.loadFromJson('galaxymenu', 'galaxymenu');
    } catch (e:Dynamic) {
        return false;
    }
    PlayState.isStoryMode = false;
    PlayState.storyDifficulty = 1;
    PlayState.seenCutscene = false;
    return true;
}
function gxRedirect(screen) {
    var nxt = FlxG.game._nextState;
    if (nxt == null) return;
    if (!(Std.isOfType(nxt, FreeplayState) || Std.isOfType(nxt, StoryMenuState) || Std.isOfType(nxt, MainMenuState))) return;
    if (!gxLoadMenu(screen)) return;
    FlxG.game._nextState = new PlayState();
}
]]
local ST = {sicks = 0, goods = 0, bads = 0, shits = 0, misses = 0, wrongs = 0, hits = 0, total = 0, maxc = 0}
local BASE = {sick = 350, good = 200, bad = 100, shit = 50}
local INC = {sick = 1, good = 0.7, bad = 0.4, shit = 0.1}
local lastRating = 'sick'

local function mult(c)
    if c > 50 then return 1.5 elseif c > 40 then return 1.4 elseif c > 30 then return 1.3
    elseif c > 20 then return 1.2 elseif c > 10 then return 1.1 end
    return 1
end

local WIN = {offset = 0, sick = 45, good = 90, bad = 135}

local function loadWindows()
    for k, field in pairs({offset = 'ratingOffset', sick = 'sickWindow', good = 'goodWindow', bad = 'badWindow'}) do
        local v = getPropertyFromClass('backend.ClientPrefs', 'data.' .. field)
        if type(v) == 'number' then WIN[k] = v end
    end
end

local function judge(i)
    local diff = math.abs(getPropertyFromGroup('notes', i, 'strumTime') - getSongPosition() + WIN.offset)
    if (playbackRate or 1) > 0 then diff = diff / (playbackRate or 1) end
    if diff <= WIN.sick then return 'sick' end
    if diff <= WIN.good then return 'good' end
    if diff <= WIN.bad then return 'bad' end
    return 'shit'
end

local hudDirty = true
local muteTime = 0.5
local muteLeft = 0

function goodNoteHitPre(i, d, t, sus)
    if not ON or sus then return end
    lastRating = judge(i)
    if lastRating == 'bad' or lastRating == 'shit' then setProperty('combo', 0) end
end

function goodNoteHit(i, d, t, sus)
    if not ON then return end
    hudDirty = true
    muteLeft = 0
    local practiceOn = getProperty('practiceMode') == true
    local scoring = not practiceOn and not botPlay
    local streak = getProperty('combo') or 0
    if sus then
        ST.hits = ST.hits + 1
        ST.total = ST.total + 1
        ST.sicks = ST.sicks + 1
        if scoring then setProperty('songScore', (getProperty('songScore') or 0) + math.floor(20 * mult(streak))) end
        return
    end
    local r = lastRating
    ST[r .. 's'] = ST[r .. 's'] + 1
    ST.hits = ST.hits + INC[r]
    ST.total = ST.total + 1
    if streak > ST.maxc then ST.maxc = streak end
    if r == 'bad' or r == 'shit' then
        if not practiceOn then
            local gain = (getPropertyFromGroup('notes', i, 'hitHealth') or 0.023) * (getProperty('healthGain') or 1)
            local pen = 0.02
            if r == 'shit' then pen = 0.04 end
            setProperty('health', (getProperty('health') or 1) - gain - pen)
        end
    elseif scoring then
        setProperty('songScore', (getProperty('songScore') or 0) + math.floor(BASE[r] * (mult(streak - 1) - 1)))
    end
end

function noteMiss(i, d, t, sus)
    if not ON then return end
    hudDirty = true
    muteLeft = muteTime
    ST.misses = ST.misses + 1
    ST.total = ST.total + 1
end

function noteMissPress(d)
    if not ON then return end
    hudDirty = true
    muteLeft = muteTime
    ST.wrongs = ST.wrongs + 1
end

function onRecalculateRating()
    hudDirty = true
end

function onResume()
    hudDirty = true
end

local dlgText = {
    ["galaxyDialogue"] = {":kastibore:Ahhh, I'm so bored...", ":kastinomic:Oh, hey there!", ":bf:Beep?", ":kastinomic:It looks like you're pretty good at this game I like to play.", ":kasti:Can you play with me for a while?", ":bf:Beep bop beep boop boop", ":kasti:Aw c'mon, don't say that, it'll be fun, I'm sure!"},
    ["gameDialogue"] = {":kasti:I knew you wouldn't disappoint me!", ":bf:Beep boop!", ":kasti:Good response! Let's end the warm up and start the REAL game."},
    ["kastimaginaDialogue"] = {":kasti:Awesome! I really had a lot of fun!", ":bf:Beep beep.", ":kasti:Yes, now it's time for our final match.", ":bf:Bop.", ":kastisad:I know three games aren't enough, but I have a job to do.", ":kasti:But I'm sure we'll meet again!", ":bf:Beep boop skdo boop?", ":kasti:You want me to transform? Sounds stupid."},
    ["conaDialogue1"] = {":gf:Oh, hi Kastimagina.", ":kastinomic:Hi, Boyfriend and Girlfriend!", ":kastinomic:Are you guys having fun here?", ":bf:Beep bop beep.", ":kasti:Haha, good to know!", ":bf:Beep scoop?", ":kastinomic:Oh, you should know that I'm an engineer here.", ":kastinomic:And I need to help out wherever there's a problem.", ":gf:Where are we going next?", ":kastinomic:Oh, we're going to that planet there to take a rest.", ":kastinomic:Wait, are there humans on this planet...?"},
    ["conaDialogue2"] = {":kastiright:Hmm...", ":kalisa:Uhh... Hello?", ":gf:Hi?", ":kastiright:Hi, who are you?", ":kalisa:I'm Kalisa.", ":kalisa:Kalisa from the Battle Cats.", ":kalisa:This is one of the planets ruled by the Cat Army.", ":kastiright:Ok...", ":bf:Beep beep bop.", ":kalisa:I'm sorry, what did you say?", ":gf:He said you look like someone he knows.", ":gf:...and he wants to rap battle.", ":kalisa:Alright...", ":gf:By the way, who are those girls there?", ":kalisa:They're Cici and Koma, they came here with me.", ":gf:Looks like they're interested by what you're doing.", ":kalisa:They're always interested by everything.", ":bf:Beep beep beep beep beep beep beep beep beep beep!"},
    ["underworldDialogue"] = {":kalisa:Pretty good.", ":kalisa:I underestimated you.", ":kalisa:Wait...", ":kalisa:Is that girl sitting on the speaker the daughter of...", ":kalisa:Never mind.", ":kalisa:I know a lot of demons in the underworld.", ":kalisa:So, are you ready for the next battle?", ":kalisa:It's getting old just to sing faster.", ":kalisa:Instead, we're switching it up."},
    ["cyberDialogue"] = {":kalisa:Well done.", ":kalisa:This is kind of fun...", ":kastiright:Always is!", ":kalisa:It looks like it's getting late, you should get some rest.", ":bf:beep.", ":gf:Hah, he said \"No.\"", ":kalisa:Alright, here's the last song, don't ask for any more.", ":kastiright:Three as always.", ":bf:Beep beep bop beep skdoo boop", ":kastiright:If that happens, I'll help you!"},
    ["familanna-pre"] = {":famitir:(Yawn) Driving the spaceship for the whole day is really tiring...", ":famitir:...even though there's no \"day\" in space.", ":SCREEN:", ":bf:Beep!", ":famitir:What?", ":gf:He wants to rap battle with you.", ":famitir:Really?", ":famiang:Do you know how harmful driving a spaceship without rest is to the human body?", ":famitir:Right now, it's time for me to rest, I really need sleep.", ":bf:Beep beep boop!", ":gf:You've become so competitive recently...", ":gf:You know she's just a 14-year-old girl like Kastimagina, right?", ":bf:Bop.", ":MUSIC:famitheme", ":famiang:Fine, you really want a rap battle?", ":fami:Let's do it.", ":fami:...I'm Familanna Arcala Mathena.", ":fami:Don't blame me for being too easy for you."},
    ["familanna-post"] = {":kastiright:Hey, Fami!", ":kastiright:You're supposed to be in bed right now.", ":kastiright:What took you so long?", ":kastiright:...oh...", ":kastiright:You had a rap battle with him, huh?", ":famitir:(Yawn) Mhm.", ":famitir:I'm so tired.", ":fami:This battle is too easy for him.", ":kastiright:I'm sure your definition of \"easy\" is...", ":fami:Let's go to my bedroom, I want to sleep already.", ":SCREEN:", ":fami:So... is everything alright?", ":kastiright:Yeah!", ":fami:I hope everything can be done smoothly.", ":kastiright:Yup.", ":fami:So, the time is approaching.", ":kastiright:Ya, we need to find \"that\" before them...", ":kastiright:Who knows what will happen if they...", ":SCREEN:", ":kastiright:Oh, it's the bedroom.", ":fami:Thanks, Kasti!", ":fami:Hopefully our plan won't be destroyed.", ":kastiright:Good night, Fami.", ":kastiright:...even there's no \"night\" in space.", ":fami:Hahaha...", ":fami:Good night, Kasti."},
    ["newton-pre"] = {":MUSIC:seriouspilot", ":famiserious:Oh, no...", ":famiserious:The time has come, \"it\" has appeared.", ":kastiright:Finally. Why did you \"Oh, no\" though?", ":famiserious:The place where it was appeared...", ":kastiserious:Oh, no... We will be too slow.", ":famiserious:Yes, they will...", ":SCREEN:", ":kastiserious:Wait...", ":kastishock:Look at it!", ":famishock:Oh my god.", ":famishock:There is an energy signal that is much higher than our technology.", ":kastiright:Seems I should go out, shouldn't I?", ":fami:Yes, be careful.", ":SCREEN:", ":MUSIC:showup", ":kastispace:(Oh...)", ":kastispace:(It's an alien.)", ":unknown:E*&T&**&E*&T*@W?", ":kastispace:(Alright, She's the type that We've never met.)", ":kastispaceserious:(It's impossible to learn their language in this short time...)", ":SCREEN:", ":bf:Beep bop?", ":kastispaceo:Oops, why are you two there?", ":gf:We're just curious.", ":gf:Is that an alien?", ":kastispace:Yes.", ":bf:Beep beep bop!", ":SCREEN:", ":bfspace:Beep beep bop bop!", ":unknown:&(*@T!*&!T(*!&**#*^(", ":unknown:(*&&)@&#%^###^@", ":unknown:(*#&(@#))(!", ":bfspace:Beep bop beep boop?", ":gfspace:C'mon, she's an alien, of course we can't understand what she means.", ":unknown:&^(^%&^$*"},
    ["destiny-pre"] = {":MUSIC:spaceship", ":famiscreen:What are they doing?", ":famiscreen:Are they... music battling?", ":kastispace:Yes.", ":famiscreen:FNF logic huh?", ":kastispace:Why not? they're having fun.", ":kastispace:Even they don't understand each other's language.", ":famiscreen:Ok, then...", ":famiscreen:There's no option other than wait.", ":kastispace:Come on, we can make it there before them.", ":famiscreen:I hope so."},
    ["peace-pre"] = {":MUSIC:showup", ":bfspace:Beep!", ":unknown:^^&#@*^#@%#%@*%^#(@", ":bfspace:Beep beep!", ":unknown:!&*%#^&*%#^*%$@*", ":bfspace:Bop!", ":famiscreen:Are you sure they can't communicate to each other?", ":kastispace:Ya, even Boyfriend is saying something nonsense.", ":kastispace:What I'm sure is that they're having fun."},
    ["peace-post"] = {":MUSIC:showup", ":bfspacesad:Beep...", ":gfspace:Don't be sad, there's always a chance to lose", ":famiscreen:Wow, he lost, so surprising.", ":SCREEN:", ":unknown:&^%#&%*%^*#@", ":bfspaceoh:Beep?", ":unknown:(^@#^(^@(#^&(", ":unknown:%&*@%#^%@*", ":SCREEN:", ":bfspaceoh:Beep?", ":kastiright:Oh! thank you!", ":kastiright:With this thing, we can get the speed that no one can achieve!", ":kastiright:(Alien technology is just better than what we've got.)", ":SCREEN:", ":MUSIC:famitheme", ":kastiright:Ok, Fami. Let's do it!", ":fami:Sit down still! We will be even faster!", ":SCREEN:", ":MUSIC:spaceship", ":kastithink:What should I say...", ":kastithink:He wasted the time, but helped us to get what we need.", ":fami:Don't care about it now, what we should do is to reach there before them...", ":MUSIC:", ":famiserious:To send them back to where they belong.", ":SCREEN:", ":none:General! Their ship is approaching there with rapid speed.", ":none:It's a shame to say it, but their speed is much faster than that we can reach.", ":none:Oh, ya?", ":none:Seems you got something powerful, huh?", ":none:Time to meet again, Kastimagina Ya."},
    ["peace-post2"] = {":MUSIC:spaceship", ":kastiright:Hey, Rara. Please help us to calculate the position of those planets.", ":rara:Ok, hmmm....", ":rara:Finished! The data will be sent to your panel.", ":kastiright:Thank you, Rara!", ":famiright:I'm still wondering. As a shrine maiden, why would you join this organization about science?", ":rara:um...", ":SCREEN:", ":MUSIC:rayarara", ":raramiko:Hmm...", ":raramiko:It's a beautiful day here.", ":raramiko:Birds are singing, flowers are...", ":MUSIC:", ":SCREEN:", ":none:(Boom)", ":raramikoshocked:What?"},
}

local SPEAKER = {
    kasti = {'L', 'enter'}, kastibore = {'L', 'bor'}, kastisad = {'L', 'sad'}, kastinomic = {'L', 'nomic'},
    kastiright = {'R', 'kasti'}, kastiserious = {'R', 'kastiserious'}, kastishock = {'R', 'kastishocked'},
    kastispace = {'R', 'kastispace'}, kastispaceserious = {'R', 'kastispaceserious'}, kastispaceo = {'R', 'kastispaceo'},
    kastithink = {'R', 'kastithink'}, kalisa = {'L', 'kalisa'}, dad = {'L', 'enter'}, bf = {'R', 'enter'},
    bfspace = {'R', 'bfspace'}, bfspacesad = {'R', 'bfspacesad'}, bfspaceoh = {'R', 'bfspaceoh'},
    gf = {'R', 'gf'}, gfspace = {'R', 'gfspace'}, fami = {'L', 'fami'}, famiright = {'R', 'fami'},
    famiang = {'L', 'famiang'}, famitir = {'L', 'famitir'}, famiserious = {'L', 'famiserious'},
    famishock = {'L', 'famishock'}, famiscreen = {'L', 'famiscreen'}, rara = {'L', 'rara'},
    raramiko = {'L', 'raramiko'}, raramikoshocked = {'L', 'raramikoshock'}, unknown = {'L', 'unknown'},
}

local ANIMS = {
    kap = {enter = 'kashow', nomic = 'kashon', sad = 'kasad', bor = 'kabor', kalisa = 'kalisa', fami = 'fami', famiang = 'famiang', famitir = 'famitir'},
    ['bubbles left'] = {fami = 'familanna', famiscreen = 'famiscreen', famiserious = 'famiserious', famishock = 'famishock', kalisa = 'kalisa',
                    rara = 'rara', raramiko = 'raramiko', raramikoshock = 'raramikoshock', unknown = 'unknown'},
    bfp = {enter = 'show', gf = 'GF', kasti = 'karight'},
    ['bubbles right'] = {enter = 'bf', bfspace = 'bfspace', bfspacesad = 'bfspacesad', bfspaceoh = 'bfspaceoh', fami = 'famiright', gf = 'gf',
                     gfspace = 'gfspace', kasti = 'kastiright', kastiserious = 'kastiserious', kastithink = 'kastithink',
                     kastishocked = 'kastishocked', kastispace = 'kastispacenormal', kastispaceo = 'kastispaceo', kastispaceserious = 'kastispaceserioous'},
}

local groupA = {galaxy = true, game = true, kastimagina = true, familanna = true, cona = true, underworld = true, cyber = true}
local DLG = {
    galaxy = {pre = 'galaxyDialogue'},
    game = {pre = 'gameDialogue'},
    kastimagina = {pre = 'kastimaginaDialogue', noFade = true, video = true},
    cona = {pre = 'conaDialogue1', bg = 'cor/anime', music = 'spaceship', fadeMusic = true, second = 'conaDialogue2'},
    underworld = {pre = 'underworldDialogue'},
    cyber = {pre = 'cyberDialogue', bg = 'cor/goodpic'},
    familanna = {pre = 'familanna-pre', bg = 'ship/fami0', screen = 'ship/fami', screenN = 0, music = 'spaceship', fadeMusic = true, freeplay = true,
                 post = 'familanna-post', postBg = 'ship/fami2', postScreenN = 2, postMusic = 'sleeptime'},
    newton = {pre = 'newton-pre', bg = 'somewhere/newton0', screen = 'somewhere/newton', screenN = 0, fadeMusic = true},
    destiny = {pre = 'destiny-pre', bg = 'somewhere/destiny0', screen = 'somewhere/destiny', screenN = 0, fadeMusic = true},
    peace = {pre = 'peace-pre', bg = 'somewhere/peace0', screen = 'somewhere/peace', screenN = 0, noFade = true, video = true,
             post = 'peace-post', postBg = 'somewhere/peace1', postScreenN = 1, storyOnlyPost = true,
             post2 = 'peace-post2', post2Bg = 'somewhere/peace7', post2ScreenN = 7},
}
local CFG = nil
local DG = nil
local dlgMade = false
local screenPrefix, screenN = nil, 0
local dgTags = {'gxDgFade', 'gxDgL', 'gxDgR', 'gxDgBox', 'gxDgShadow', 'gxDgText'}

local function dtext(tag, x, y, color)
    makeLuaText(tag, '', 768, x, y)
    setTextFont(tag, 'vcr.ttf')
    setTextSize(tag, 32)
    setTextColor(tag, color)
    setTextAlignment(tag, 'left')
    setTextBorder(tag, 0, '000000')
    setObjectCamera(tag, 'other')
    addLuaText(tag)
    setProperty(tag .. '.visible', false)
end

local function makeDialogue()
    makeLuaSprite('gxDgBg', nil, 0, 0)
    setObjectCamera('gxDgBg', 'other')
    addLuaSprite('gxDgBg', true)
    setProperty('gxDgBg.visible', false)
    makeLuaSprite('gxDgFade', nil, 0, 0)
    makeGraphic('gxDgFade', 1280, 720, 'B3DFD8')
    setObjectCamera('gxDgFade', 'other')
    addLuaSprite('gxDgFade', true)
    setProperty('gxDgFade.visible', false)
    for index, tag in ipairs({'gxDgL', 'gxDgR'}) do
        makeLuaSprite(tag, nil, 0, 40)
        setObjectCamera(tag, 'other')
        addLuaSprite(tag, true)
        setProperty(tag .. '.visible', false)
    end
    makeAnimatedLuaSprite('gxDgBox', 'galaxy/dialogue/speech bubble', -20, 380)
    addAnimationByPrefix('gxDgBox', 'normalOpen', 'Speech Bubble Normal Open', 24, false)
    scaleObject('gxDgBox', 0.9, 0.9)
    screenCenter('gxDgBox', 'x')
    setObjectCamera('gxDgBox', 'other')
    addLuaSprite('gxDgBox', true)
    setProperty('gxDgBox.visible', false)
    dtext('gxDgShadow', 242, 502, 'D89494')
    dtext('gxDgText', 240, 500, '3F2021')
    dlgMade = true
end

local function showBg(path)
    if path == nil then return end
    loadGraphic('gxDgBg', 'galaxy/dialogue/bg/' .. path)
    setProperty('gxDgBg.visible', true)
    setProperty('gxDgBg.alpha', 1)
end

local function hideDialogue(alsoBg)
    for index, tag in ipairs(dgTags) do setProperty(tag .. '.visible', false) end
    if alsoBg then setProperty('gxDgBg.visible', false) end
end

local function dlgMusic(name)
    if name == nil or name == '' then
        runHaxeFunction('gxStopMusic', {})
    else
        playMusic('galaxy/' .. name, 0.8, true)
    end
end

local function showPortrait(side, anim)
    local song = string.lower(songName or '')
    local atlas
    if side == 'L' then
        if groupA[song] then atlas = 'kap' else atlas = 'bubbles left' end
    else
        if groupA[song] then atlas = 'bfp' else atlas = 'bubbles right' end
    end
    local key = ANIMS[atlas][anim]
    if key == nil then return end
    local tag, other = 'gxDgR', 'gxDgL'
    if side == 'L' then tag, other = 'gxDgL', 'gxDgR' end
    loadGraphic(tag, 'galaxy/dialogue/p/' .. atlas .. ' ' .. key)
    scaleObject(tag, 0.9, 0.9)
    setProperty(tag .. '.x', (side == 'L') and 64 or 0)
    setProperty(tag .. '.y', 40)
    setProperty(tag .. '.visible', true)
    setProperty(other .. '.visible', false)
end

local function startLine()
    while DG.i <= #DG.lines do
        local line = DG.lines[DG.i]
        local who, rest = string.match(line, '^:([^:]*):(.*)$')
        if who == nil then who, rest = '', line end
        rest = string.gsub(rest, '^%s+', '')
        rest = string.gsub(rest, '%s+$', '')
        if who == 'MUSIC' then
            dlgMusic(rest)
            DG.i = DG.i + 1
        elseif who == 'SCREEN' then
            if screenPrefix ~= nil then
                screenN = screenN + 1
                showBg(screenPrefix .. screenN)
            end
            DG.i = DG.i + 1
        else
            DG.full = rest
            DG.shown = 0
            DG.typeT = 0
            DG.typing = true
            setTextString('gxDgText', '')
            setTextString('gxDgShadow', '')
            if who == 'none' then
                setProperty('gxDgL.visible', false)
                setProperty('gxDgR.visible', false)
            elseif SPEAKER[who] ~= nil then
                showPortrait(SPEAKER[who][1], SPEAKER[who][2])
            end
            return
        end
    end
end
local function dgStart(name, opts, onDone)
    if not dlgMade then makeDialogue() end
    local lines = {}
    for index, l in ipairs(dlgText[name] or {}) do lines[#lines + 1] = l end
    if opts.firstMusic and lines[1] ~= nil then
        local m = string.match(lines[1], '^:MUSIC:(.*)$')
        if m ~= nil then
            dlgMusic(m)
            table.remove(lines, 1)
        end
    end
    DG = {lines = lines, i = 1, phase = 'wait', t = 0, opts = opts, onDone = onDone, full = '', shown = 0, typing = false}
    setProperty('inCutscene', true)
end

local function dgOpen()
    setProperty('gxDgFade.alpha', 0)
    setProperty('gxDgFade.visible', true)
    for index, tag in ipairs({'gxDgBox', 'gxDgShadow', 'gxDgText'}) do
        setProperty(tag .. '.visible', true)
        setProperty(tag .. '.alpha', 1)
    end
    playAnim('gxDgBox', 'normalOpen', true)
    DG.phase = 'opening'
    DG.t = 0
    DG.fadeT = 0
end

local function dgPressed()
    return mouseClicked('left') or getPropertyFromClass('flixel.FlxG', 'keys.justPressed.ANY') == true
end

local function updateDialogue(elapsed)
    if DG == nil then return end
    DG.t = DG.t + elapsed
    if DG.phase == 'wait' then
        if DG.t >= 2.1 then dgOpen() end
        return
    end
    DG.fadeT = (DG.fadeT or 0) + elapsed
    if DG.phase ~= 'closing' then
        local a = math.min(0.4, math.floor(DG.fadeT / 0.83) * 0.08)
        if a ~= DG.fadeA then
            DG.fadeA = a
            setProperty('gxDgFade.alpha', a)
        end
    end
    if DG.phase == 'opening' then
        if DG.t >= 5 / 24 then
            DG.phase = 'talk'
            startLine()
        end
        return
    end
    if DG.phase == 'talk' then
        if DG.typing then
            DG.typeT = DG.typeT + elapsed
            local want = math.floor(DG.typeT / 0.04)
            if want > #DG.full then want = #DG.full end
            if want > DG.shown then
                DG.shown = want
                local s = string.sub(DG.full, 1, DG.shown)
                setTextString('gxDgText', s)
                setTextString('gxDgShadow', s)
                playSound('galaxy/pixelText', 0.6)
            end
            if DG.shown >= #DG.full then DG.typing = false end
        end
        if dgPressed() then
            if DG.typing then
                DG.typing = false
                DG.shown = #DG.full
                setTextString('gxDgText', DG.full)
                setTextString('gxDgShadow', DG.full)
            elseif DG.i >= #DG.lines then
                if DG.opts.fadeMusic then soundFadeOut('', 2.2, 0) end
                if DG.opts.noFade then
                    local done = DG.onDone
                    DG = nil
                    hideDialogue(false)
                    done()
                else
                    DG.phase = 'closing'
                    DG.t = 0
                end
            else
                playSound('galaxy/clickText', 0.8)
                DG.i = DG.i + 1
                startLine()
            end
        end
        return
    end
    if DG.phase == 'closing' then
        local step = math.min(5, math.floor(DG.t / 0.2))
        if step ~= DG.closeStep then
            if DG.closeStep == nil then
                setProperty('gxDgL.visible', false)
                setProperty('gxDgR.visible', false)
            end
            DG.closeStep = step
            local a = 1 - step / 5
            setProperty('gxDgBox.alpha', a)
            setProperty('gxDgText.alpha', a)
            setProperty('gxDgShadow.alpha', a)
            setProperty('gxDgFade.alpha', 0.4 - step * 0.08)
        end
        if DG.t >= 1.2 then
            local done = DG.onDone
            DG = nil
            hideDialogue(false)
            done()
        end
    end
end

local startAllowed = false

local function beginSong()
    startAllowed = true
    setProperty('gxDgBg.visible', false)
    setProperty('inCutscene', false)
    startCountdown()
end

local function bossVideo()
    local song = string.lower(songName or '')
    local diff = getPropertyFromClass('states.PlayState', 'storyDifficulty') or 1
    local weeks = runHaxeFunction('gxWeeks', {})
    local canSkip = false
    if type(weeks) == 'string' then
        if song == 'kastimagina' then canSkip = string.sub(weeks, 1, 1) == '1' end
        if song == 'peace' then canSkip = string.sub(weeks, 3, 3) == '1' end
    end
    startAllowed = true
    setProperty('gxDgBg.visible', false)
    setProperty('inCutscene', false)
    if startVideo('galaxy/' .. song .. '/' .. diff, canSkip) == true then
        playMusic('galaxy/' .. song, 1, false)
    else
        startCountdown()
    end
end

local function runPre()
    local c = CFG
    screenPrefix, screenN = c.screen, c.screenN or 0
    showBg(c.bg)
    if c.music then dlgMusic(c.music) end
    local after = beginSong
    if c.video then after = bossVideo
    elseif c.second then
        after = function()
            setProperty('gxDgBg.visible', false)
            screenPrefix = nil
            dgStart(c.second, {}, beginSong)
        end
    end
    dgStart(c.pre, {firstMusic = (c.music == nil), fadeMusic = c.fadeMusic, noFade = c.noFade}, after)
end

local PORTRAIT = {kastimagina = 'kastimagina', kalisa = 'kalisa', unknown = 'unknown', mathena = 'mathena', gf = 'gf'}
local songPortrait = {tutorial = 'gf', galaxy = 'kastimagina', game = 'kastimagina', kastimagina = 'kastimagina',
                       familanna = 'mathena', cona = 'kalisa', underworld = 'kalisa', cyber = 'kalisa',
                       newton = 'unknown', destiny = 'unknown', peace = 'unknown'}
local RS = nil
local rsTexts = {'gxRsScore', 'gxRsBest', 'gxRsAcc', 'gxRsCombo', 'gxRsSong'}
local rsCounts = {'gxRsSick', 'gxRsGood', 'gxRsBad', 'gxRsShit', 'gxRsMiss', 'gxRsWrong'}

local shownText, shownAlpha = {}, {}

local function putText(tag, str)
    if shownText[tag] ~= str then
        shownText[tag] = str
        setTextString(tag, str)
    end
end

local function putAlpha(tag, a)
    if shownAlpha[tag] ~= a then
        shownAlpha[tag] = a
        setProperty(tag .. '.alpha', a)
    end
end

local function rtext(tag, str, x, y, font, size, color, align)
    makeLuaText(tag, str, 768, x, y)
    setTextFont(tag, font)
    setTextSize(tag, size)
    setTextColor(tag, color)
    setTextAlignment(tag, align)
    setTextBorder(tag, 0, '000000')
    setObjectCamera(tag, 'other')
    addLuaText(tag)
    putAlpha(tag, 0)
    setProperty(tag .. '.visible', false)
end

local function fmtAcc(a)
    if a == math.floor(a) then return string.format('%d', a) end
    local s = string.format('%.2f', a)
    s = s:gsub('0$', '')
    return s
end

local function makeResults()
    makeLuaSprite('gxRsBg', nil, 0, 0)
    makeGraphic('gxRsBg', 1280, 720, '000000')
    setObjectCamera('gxRsBg', 'other')
    addLuaSprite('gxRsBg', true)
    setProperty('gxRsBg.alpha', 0.7)
    setProperty('gxRsBg.visible', false)
    local pic = PORTRAIT[string.lower(dadName or '')] or songPortrait[string.lower(songName or '')] or 'unknown'
    makeLuaSprite('gxRsChara', 'galaxy/results/' .. pic, 50, -40)
    setObjectCamera('gxRsChara', 'other')
    addLuaSprite('gxRsChara', true)
    putAlpha('gxRsChara', 0)
    setProperty('gxRsChara.visible', false)
    rtext('gxRsScore', '0', 550, 80, 'tech.ttf', 120, 'FFFF00', 'left')
    rtext('gxRsBest', '', 650, 195, 'vcr.ttf', 30, 'FFFF00', 'left')
    rtext('gxRsAcc', 'Accuracy:0%', 550, 225, 'pixel.otf', 50, 'FFFFFF', 'left')
    rtext('gxRsCombo', 'Max Combo:0', 550, 315, 'pixel.otf', 40, 'FFFFFF', 'left')
    rtext('gxRsSong', (songName or '') .. ' (' .. (difficultyName or '') .. ')', 10, 670, 'pixel.otf', 30, 'FFFFFF', 'left')
    local wrongs = string.lower(songName or '') == 'familanna'
    local xs = {200, 350, 500, 650, 800}
    if wrongs then xs = {200, 320, 440, 560, 680, 800} end
    for k, tag in ipairs(rsCounts) do
        if xs[k] then rtext(tag, '', xs[k], 650, 'vcr.ttf', 30, 'FFFFFF', 'center') end
    end
end

local function rankOf(acc)
    if acc >= 100 then return 'FNF' elseif acc >= 95 then return 'S' elseif acc >= 90 then return 'A'
    elseif acc >= 80 then return 'B' elseif acc >= 70 then return 'C' end
    return 'D'
end

local function showResults(oldBest)
    local acc = 0
    if ST.total > 0 then acc = math.floor(ST.hits / ST.total * 10000 + 0.5) / 100 end
    RS = {score = math.floor((getProperty('songScore') or 0) + 0.5), best = oldBest or 0, acc = acc, maxc = ST.maxc,
          fc = (getProperty('songMisses') or 0) == 0, practice = getProperty('practiceMode'),
          ls = 0, la = 0, lc = 0, ended = false, rankShown = false, rank = rankOf(acc), charaY = -40}
    makeAnimatedLuaSprite('gxRsRank', 'galaxy/rank ' .. RS.rank, 475, 125)
    addAnimationByPrefix('gxRsRank', 'rank', RS.rank, 30, false)
    setProperty('gxRsRank.scale.x', 1 / 0.75)
    setProperty('gxRsRank.scale.y', 1 / 0.75)
    setObjectCamera('gxRsRank', 'other')
    addLuaSprite('gxRsRank', true)
    runHaxeFunction('gxFront', {'gxRsRank'})
    setProperty('gxRsRank.visible', false)
    local counts = {'Sick\n' .. ST.sicks .. '\n', 'Good\n' .. ST.goods .. '\n', 'Bad\n' .. ST.bads .. '\n',
                    'Shit\n' .. ST.shits .. '\n', 'Miss\n' .. ST.misses .. '\n', 'Wrong\n' .. ST.wrongs .. '\n'}
    for k, tag in ipairs(rsCounts) do
        if luaTextExists(tag) then setTextString(tag, counts[k]); setProperty(tag .. '.visible', true) end
    end
    setProperty('gxScore.visible', false)
    setProperty('gxProgress.visible', false)
    setProperty('gxRsBg.visible', true)
    setProperty('gxRsChara.visible', true)
    for index, tag in ipairs(rsTexts) do setProperty(tag .. '.visible', true) end
    playMusic('galaxy/result', 1, true)
end

local function hideResults()
    setProperty('gxRsBg.visible', false)
    setProperty('gxRsChara.visible', false)
    if luaSpriteExists('gxRsRank') then setProperty('gxRsRank.visible', false) end
    for index, tag in ipairs(rsTexts) do setProperty(tag .. '.visible', false) end
    for index, tag in ipairs(rsCounts) do
        if luaTextExists(tag) then setProperty(tag .. '.visible', false) end
    end
end

local function fadeIn(tag, amount)
    local a = (shownAlpha[tag] or 0) + amount
    if a > 1 then a = 1 end
    putAlpha(tag, a)
end

local afterResults

local function updateResults(elapsed)
    if RS == nil or RS.ended then return end
    local k = 1 - 0.8 ^ (elapsed * 60)
    RS.t = (RS.t or 0) + elapsed
    RS.fs = (RS.fs or 0) + (RS.score - (RS.fs or 0)) * k
    RS.fa = (RS.fa or 0) + (RS.acc - (RS.fa or 0)) * k
    RS.fc2 = (RS.fc2 or 0) + (RS.maxc - (RS.fc2 or 0)) * k
    if math.abs(RS.fs - RS.score) < 5 or RS.t > 4 then
        RS.fs, RS.fa, RS.fc2 = RS.score, RS.acc, RS.maxc
    end
    RS.ls = math.floor(RS.fs + 0.5)
    RS.la = math.floor(RS.fa * 100 + 0.5) / 100
    RS.lc = math.floor(RS.fc2 + 0.5)
    if RS.fs == RS.score then
        RS.ls, RS.la, RS.lc = RS.score, RS.acc, RS.maxc
    end
    putText('gxRsScore', tostring(RS.ls))
    if RS.practice then
        putText('gxRsBest', '')
    elseif RS.ls > RS.best then
        putText('gxRsBest', '(NEW BEST ' .. RS.best .. ' +' .. (RS.ls - RS.best) .. ')')
    else
        putText('gxRsBest', '(HIGH SCORE ' .. RS.best .. ' ' .. (RS.ls - RS.best) .. ')')
    end
    putText('gxRsAcc', 'Accuracy:' .. fmtAcc(RS.la) .. '%')
    local ct = 'Max Combo:' .. RS.lc
    if RS.fc and RS.lc == RS.maxc and not RS.fcShown then
        RS.fcShown = true
        setTextColor('gxRsCombo', 'FFFF00')
    end
    if RS.fcShown then ct = ct .. '(FC)' end
    putText('gxRsCombo', ct)
    local f = elapsed * 6
    for index, tag in ipairs(rsTexts) do fadeIn(tag, f) end
    fadeIn('gxRsChara', elapsed)
    if RS.charaY < 60 then
        RS.charaY = math.min(60, RS.charaY + 100 * elapsed)
        setProperty('gxRsChara.y', RS.charaY)
    end
    if RS.ls == RS.score then
        if not RS.rankShown then
            RS.rankShown = true
            setProperty('gxRsRank.visible', true)
            playAnim('gxRsRank', 'rank', true)
        end
        for index, tag in ipairs(rsCounts) do
            if luaTextExists(tag) then fadeIn(tag, elapsed * 3) end
        end
        if mouseClicked('left') or keyJustPressed('accept') or keyJustPressed('back') then
            RS.ended = true
            afterResults()
        end
    end
end

local seq = nil
local leaving = false
local forceEnd = false

local function finishSong()
    seq = nil
    forceEnd = true
    endSong()
end

local function startTrans(kind)
    seq = {kind = kind, phase = 'down', t = 0}
    setProperty('gxTrans.y', -1080)
    setProperty('gxTrans.visible', true)
    runHaxeFunction('gxFront', {'gxTrans'})
end

local NK = nil
local function startNinkmi()
    makeLuaSprite('gxNink', 'galaxy/dialogue/ninkmi', 0, 0)
    setObjectCamera('gxNink', 'other')
    addLuaSprite('gxNink', true)
    runHaxeFunction('gxFront', {'gxNink'})
    setProperty('gxNink.alpha', 0)
    NK = {mobile = (buildTarget == 'android' or buildTarget == 'ios'), alpha = 0}
end

local post2Done = false

afterResults = function()
    if CFG ~= nil and CFG.post2 ~= nil and isStoryMode and not getProperty('practiceMode') and not post2Done then
        post2Done = true
        hideResults()
        screenPrefix, screenN = CFG.screen, CFG.post2ScreenN or 0
        showBg(CFG.post2Bg)
        dgStart(CFG.post2, {firstMusic = true}, function()
            setProperty('gxDgBg.visible', false)
            startNinkmi()
        end)
        return
    end
    local left = 0
    if isStoryMode then left = runHaxeFunction('gxSongsLeft', {}) or 0 end
    if isStoryMode and type(left) == 'number' and left > 1 then startTrans('next') else startTrans('menu') end
end

local function updateNinkmi(elapsed)
    if NK == nil then return end
    local a = NK.alpha
    if a < 1 then
        a = math.min(1, a + elapsed * 3)
        NK.alpha = a
        setProperty('gxNink.alpha', a)
    end
    local go = keyJustPressed('accept')
    if mouseClicked('left') then
        if NK.mobile then go = true
        else runHaxeFunction('gxOpenURL', {'https://allen98637.github.io/games/ninkmi'}) end
    end
    if go and a >= 1 then
        NK = nil
        startTrans('menu')
    end
end

local function updateSeq(elapsed)
    if seq == nil then return end
    seq.t = seq.t + elapsed
    if seq.phase == 'down' then
        local p = seq.t / 0.7
        if p > 1 then p = 1 end
        setProperty('gxTrans.y', -1080 + 1080 * p)
        if p >= 1 then
            hideResults()
            if seq.kind == 'menu' then
                seq.phase = 'go'
                leaving = true
                local screen = 'freeplay'
                if isStoryMode then screen = 'story' end
                if runHaxeFunction('gxLoadMenu', {screen}) ~= true or callOnLuas('galaxyLoad', {}) ~= true then finishSong() end
            else
                seq.phase = 'go'
                leaving = true
                local ready = runHaxeFunction('gxNextStorySong', {}) == true or runHaxeFunction('gxLoadMenu', {'story'}) == true
                if not ready or callOnLuas('galaxyLoad', {}) ~= true then finishSong() end
            end
        end
    end
end

local hxOK = false
local hud = {score = -1, color = nil, progress = -1}
local wantPre = false
local preRequested = false
local setupDone = false

function onCreate()
    local song = string.lower(songName or '')
    if not galaxySongs[song] then return end
    ON = true
    CFG = DLG[song]
    local seen = (getPropertyFromClass('states.PlayState', 'seenCutscene') == true)
    wantPre = (CFG ~= nil and CFG.pre ~= nil and (isStoryMode or CFG.freeplay == true) and not seen)
end

function onCreatePost()
    if not ON then return end
    loadWindows()
    local bgY = 648
    if downscroll then bgY = 72 end

    setHealthBarColors('FF0000', '66FF33')
    setProperty('healthBar.y', bgY)
    setProperty('iconP1.y', bgY + 4 - 75)
    setProperty('iconP2.y', bgY + 4 - 75)
    setProperty('scoreTxt.visible', false)
    setProperty('timeBar.visible', false)
    setProperty('timeTxt.visible', false)
    makeLuaText('gxScore', 'Score:0', 0, 750.5, bgY + 30)
    setTextFont('gxScore', 'vcr.ttf')
    setTextSize('gxScore', 16)
    setTextBorder('gxScore', 1, '000000')
    makeLuaSprite('gxProgress', nil, 0, 0)
    makeGraphic('gxProgress', 1280, 5, 'FFFFFF')
    setObjectCamera('gxProgress', 'hud')
    setProperty('gxProgress.alpha', 0.8)
    setProperty('gxProgress.origin.x', 0)
    setProperty('gxProgress.scale.x', 0)
    addLuaSprite('gxProgress', true)
    setProperty('comboGroup.x', 256)
    if CFG ~= nil then makeDialogue() end
    makeResults()
    makeLuaSprite('gxTrans', 'galaxymenu/trans', 0, -1080)
    setObjectCamera('gxTrans', 'other')
    addLuaSprite('gxTrans', true)
    setProperty('gxTrans.visible', false)

    runHaxeCode(HX)
    hxOK = (runHaxeFunction('gxPing', {}) == true)
    if not hxOK or runHaxeFunction('gxScoreUnderIcons', {}) ~= true then addLuaText('gxScore') end
    setupDone = true
    if preRequested then runPre() end
end

function onStartCountdown()
    if not ON or startAllowed or not wantPre then return end
    if not preRequested then
        preRequested = true
        if setupDone then runPre() end
    end
    return Function_Stop
end

local outroDone = false
local endBusy = false
local calm = nil

local function updateCalm(elapsed)
    if not calm then return end
    calm.t = calm.t + elapsed
    if calm.out then
        local a = 1 - calm.t / 0.3
        if a < 0 then a = 0 end
        runHaxeFunction('gxHudAlpha', {a})
        if a <= 0 then
            callOnLuas('galaxySettle', {})
            setProperty('camHUD.zoom', 1)
            setProperty('camHUD.angle', 0)
            calm = {out = false, t = 0}
        end
    else
        local a = calm.t / 0.5
        if a > 1 then a = 1 end
        runHaxeFunction('gxHudAlpha', {a})
        if a >= 1 then calm = false end
    end
end

local function toResults()
    if isStoryMode then runHaxeFunction('gxWeekDone', {}) end
    local oldBest = runHaxeFunction('gxSaveSong', {})
    if type(oldBest) ~= 'number' then oldBest = 0 end
    showResults(oldBest)
end

function onSongStart()
    if ON and hxOK then runHaxeFunction('gxHoldEnd', {}) end
end

function onEndSong()
    if not ON or not hxOK or forceEnd then return end
    if RS ~= nil or seq ~= nil or DG ~= nil or endBusy then return Function_Stop end
    setProperty('startedCountdown', false)
    if calm == nil then calm = {out = true, t = 0} end
    if CFG ~= nil and CFG.post ~= nil and not outroDone and not getProperty('practiceMode') and (not CFG.storyOnlyPost or isStoryMode) then
        outroDone = true
        endBusy = true
        screenPrefix, screenN = CFG.screen, CFG.postScreenN or 0
        showBg(CFG.postBg)
        if CFG.postMusic then dlgMusic(CFG.postMusic) end
        dgStart(CFG.post, {firstMusic = (CFG.postMusic == nil)}, function()
            setProperty('gxDgBg.visible', false)
            endBusy = false
            toResults()
        end)
        return Function_Stop
    end
    toResults()
    return Function_Stop
end

function onUpdatePost(elapsed)
    if not ON then return end
    if muteLeft > 0 then
        muteLeft = muteLeft - elapsed
        if muteLeft <= 0 then setProperty('vocals.volume', 1) end
    end
    updateDialogue(elapsed)
    updateNinkmi(elapsed)
    updateResults(elapsed)
    updateSeq(elapsed)
    updateCalm(elapsed)
    if RS ~= nil then return end
    if hudDirty then
        hudDirty = false
        local pts = math.floor((getProperty('songScore') or 0) + 0.5)
        if pts ~= hud.score then
            hud.score = pts
            setTextString('gxScore', 'Score:' .. pts)
        end
        local color = 'FFFFFF'
        if getProperty('practiceMode') == true then color = '00A9E0'
        elseif ratingFC == 'SFC' or (totalPlayed or 0) == 0 then color = 'FF00EE'
        elseif ratingFC == 'GFC' then color = 'FFFF00' end
        if color ~= hud.color then
            hud.color = color
            setTextColor('gxScore', color)
        end
    end

    local len = songLength or 0
    local p = 0
    if len > 0 then p = getSongPosition() / len end
    if p < 0 then p = 0 elseif p > 1 then p = 1 end
    p = math.floor(p * 1280 + 0.5) / 1280
    if p ~= hud.progress then
        hud.progress = p
        setProperty('gxProgress.scale.x', p)
    end
end

function onDestroy()
    if ON and hxOK and not leaving then
        local screen = 'freeplay'
        if isStoryMode then screen = 'story' end
        runHaxeFunction('gxRedirect', {screen})
    end
end
