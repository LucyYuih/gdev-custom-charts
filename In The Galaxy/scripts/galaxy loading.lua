local HX = [[
import states.LoadingState;
import backend.MusicBeatState;
import flixel.addons.transition.FlxTransitionableState;

var HOLD = 0.7;
var FADE = 0.5;
var CURTAIN = 0.5;
var STALL = 20;
var ART = ['loadbg', 'loadingtext', 'loadingcom1', 'loadingcom2', 'loadingcom3'];
var BUMP = [1.05, 1.1, 1.4, 1.4, 1.4];
var EASE = [0.1, 0.1, 0.2, 0.2, 0.2];

var ld = null;

function putOnTop(s, cam) {
    s.cameras = [cam];
    game.insert(game.members.length, s);
    return s;
}

function gxLoadStart() {
    if (ld != null) return true;
    var cam = new FlxCamera();
    cam.bgColor = 0xFF000000;
    FlxG.cameras.add(cam, false);
    var shown = [true, true, FlxG.save.data.galaxyWeek1 == true, FlxG.save.data.galaxyWeek2 == true, FlxG.save.data.galaxyWeek3 == true];
    var art = [];
    for (i in 0...ART.length) {
        var s = new FlxSprite().loadGraphic(Paths.image('galaxy/loading/' + ART[i]));
        s.antialiasing = ClientPrefs.data.antialiasing;
        s.visible = shown[i];
        art.push(putOnTop(s, cam));
    }
    var bar = putOnTop(new FlxSprite(0, FlxG.height - 20).makeGraphic(FlxG.width, 10, 0xFFFF16D2), cam);
    bar.scale.x = 0;
    var curtain = putOnTop(new FlxSprite().loadGraphic(Paths.image('galaxymenu/trans')), cam);
    var fade = putOnTop(new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF000000), cam);
    fade.alpha = 0;
    ld = {art: art, bar: bar, curtain: curtain, fade: fade, phase: 0, t: 0.0, frames: 0,
          target: 0.0, progress: 0.0, last: -1.0, stall: 0.0, curtainT: 0.0};
    return true;
}

function loadProgress() {
    if (LoadingState.checkLoaded()) return 1.0;
    var m = LoadingState.loadMax;
    if (m <= 0) return 0.0;
    return Math.min(0.99, LoadingState.loaded / m);
}

function finish(force) {
    ld.phase = 4;
    if (!force) {
        LoadingState.loadAndSwitchState(new PlayState(), true, false);
        return;
    }
    if (FlxG.sound.music != null) FlxG.sound.music.stop();
    FlxTransitionableState.skipNextTransIn = true;
    MusicBeatState.switchState(new PlayState());
}

function gxLoadForce() {
    if (ld == null) return false;
    finish(true);
    return true;
}

function gxLoadTick(elapsed, bump) {
    if (ld == null) return 0;
    if (ld.phase == 4) return 2;

    if (ld.curtain != null) {
        ld.curtainT = ld.curtainT + elapsed;
        var p = Math.min(1, ld.curtainT / CURTAIN);
        ld.curtain.y = -ld.curtain.height * (1 - (1 - p) * (1 - p));
        if (p >= 1) {
            ld.curtain.visible = false;
            ld.curtain = null;
        }
    }

    for (i in 0...ld.art.length) {
        var s = ld.art[i];
        if (bump) s.scale.set(BUMP[i], BUMP[i]);
        else if (s.scale.x != 1) {
            var v = FlxMath.lerp(s.scale.x, 1, EASE[i]);
            if (Math.abs(v - 1) < 0.001) v = 1;
            s.scale.set(v, v);
        }
    }

    ld.t = ld.t + elapsed;
    if (ld.phase == 0) {
        ld.frames = ld.frames + 1;
        if (ld.frames >= 2) {
            LoadingState.prepareToSong();
            ld.phase = 1;
            ld.t = 0;
        }
    } else if (ld.phase == 1) {
        var p = loadProgress();
        ld.target = p;
        if (p != ld.last) {
            ld.last = p;
            ld.stall = 0;
        } else ld.stall = ld.stall + elapsed;
        if (p >= 1) {
            ld.phase = 2;
            ld.t = 0;
        } else if (ld.stall > STALL) {
            finish(true);
            return 2;
        }
    } else if (ld.phase == 2) {
        if (ld.t >= HOLD) {
            ld.phase = 3;
            ld.t = 0;
        }
    } else if (ld.phase == 3) {
        ld.fade.alpha = Math.min(1, ld.t / FADE);
        if (ld.t >= FADE) {
            finish(false);
            return 2;
        }
    }

    ld.progress = FlxMath.lerp(ld.target, ld.progress, Math.exp(-elapsed * 15));
    ld.bar.scale.x = ld.progress;
    return 1;
}
]]

local LIMIT = 60
local ready = false
local state = nil

function galaxyLoad()
    if state ~= nil then return true end
    if not ready then
        runHaxeCode(HX)
        ready = true
    end
    if runHaxeFunction('gxLoadStart', {}) ~= true then return false end
    state = {t = 0, misses = 0, done = false}
    return true
end

function onUpdatePost(elapsed)
    if state == nil or state.done then return end
    state.t = state.t + elapsed
    local r = runHaxeFunction('gxLoadTick', {elapsed, keyJustPressed('accept') or mouseClicked('left')})
    if r == 2 then
        state.done = true
    elseif r == 1 then
        state.misses = 0
    else
        state.misses = state.misses + 1
    end
    if not state.done and (state.misses >= 30 or state.t > LIMIT) then
        state.done = true
        if runHaxeFunction('gxLoadForce', {}) ~= true then exitSong(true) end
    end
end

function onPause()
    if state ~= nil then return Function_Stop end
end
