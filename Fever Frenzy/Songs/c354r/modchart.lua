local showOnlyStrums = false
local strumLine1Visible = true
local strumLine2Visible = true

function setActorX(val, i)
	setPropertyFromGroup("strumLineNotes", i, "x", val)
end
function setActorY(val, i)
	setPropertyFromGroup("strumLineNotes", i, "y", val)
end
function tweenPosXAngle(id, x, angle, time)
	noteTweenX("strumX"..id, id, x, time)
	noteTweenAngle("strumAngle"..id, id, angle, time)
end
function tweenPosYAngle(id, x, angle, time)
	noteTweenY("strumY"..id, id, x, time)
	noteTweenAngle("strumAngle"..id, id, angle, time)
end
function set(id, val)
	return setProperty(id, val)
end
function get(id)
	return getProperty(id)
end

function onCreate()
    for i = 0, 7 do
		_G['defaultStrum'..i..'X'] = 0
		_G['defaultStrum'..i..'Y'] = 0
	end
end

function onCountdownStarted()
    for i = 0, 3 do
		local ri = i
		_G['defaultStrum'..i..'X'] = _G["defaultOpponentStrumX"..ri]
		_G['defaultStrum'..i..'Y'] = _G["defaultOpponentStrumY"..ri]
	end
	for i = 4, 7 do
		local ri = i-4
		_G['defaultStrum'..i..'X'] = _G["defaultPlayerStrumX"..ri]
		_G['defaultStrum'..i..'Y'] = _G["defaultPlayerStrumY"..ri]
	end
end

function onSongStart()
    showOnlyStrums = true
	strumLine1Visible = false
	strumLine2Visible = false
end

function onUpdatePost(elapsed)
    -- variables that need to exist
    if not hideHud then
        if showOnlyStrums then
            doTweenAlpha('healthBarBGtween', 'healthBarBG',0,0.000114514, 'linear');
      doTweenAlpha('black', 'black',0,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',0,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',0,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',0,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',0,0.000114514, 'linear');
      doTweenAlpha('iconP2tween', 'iconP2',0,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',0,0.000114514, 'linear');
      doTweenAlpha('iconP1tween', 'iconP1',0,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',0,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',0,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',0,0.000114514, 'linear');
	  setProperty('iconP1F.visible',false)
	  setProperty('iconP2F.visible',false)
        else
            doTweenAlpha('healthBarBGtween', 'healthBarBG',1,0.000114514, 'linear');
      doTweenAlpha('black', 'black',1,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',1,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',1,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',1,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',1,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',1,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',1,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',1,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',1,0.000114514, 'linear');
	  setProperty('iconP1F.visible',true)
	  setProperty('iconP2F.visible',true)
        end
    end

    local p1 = strumLine1Visible;
    local p2 = strumLine2Visible;

    for i = 0, 3 do
        setPropertyFromGroup('strumLineNotes', i, 'visible', p1)
        if (i <= getProperty('playerStrums.length')) then
            setPropertyFromGroup('playerStrums', i, 'visible', p2)
        end
    end

    -- Song Modcharts
    if curStep == 0 then
        set('camHUD.zoom', 1)
    end

    if curStep >= 1536 and curStep < 1792 then
        local currentBeat = (getSongPosition() / 1000) * (bpm / 60)
        for i = 0, 7 do
            setActorX(_G['defaultStrum'..i..'X'] + 10 * math.sin((currentBeat + i*50) * math.pi), i)
            setActorY(_G['defaultStrum'..i..'Y'] + 10 * math.cos((currentBeat + i*0.25) * math.pi), i)
        end
    end

    if curStep == 128 then
        showOnlyStrums = false
        strumLine1Visible = true
        strumLine2Visible = true
    end

    if curStep >= 1216 and curStep < 1280 then
        local currentBeat = (getSongPosition() / 1000) * (bpm / 120)
        for i = 0, 7 do
            setActorX(_G['defaultStrum'..i..'X'] + 25 * math.sin((currentBeat + i*50) * math.pi), i)
            setActorY(_G['defaultStrum'..i..'Y'] + 2 * math.cos((currentBeat + i*0.25) * math.pi), i)
        end
    end

    if curStep == 65 then
        doTweenZoom('camTween', 'camGame', 0.44, 0.001, 'BounceOut')
    end

    if curStep == 85 then
        doTweenZoom('camTween', 'camGame', 0.46, 0.001, 'BounceOut')
    end

    if curStep == 1792 then
        local currentBeat = (getSongPosition() / 1000) * (bpm / 120)
            for i = 0, 7 do
            tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.6)
            tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.6)
        end
    end

    if curStep == 97 then
        doTweenZoom('camTween', 'camGame', 0.48, 0.001, 'BounceOut')
    end

    if curStep == 117 then
        doTweenZoom('camTween', 'camGame', 0.50, 1, 'BounceOut')
        set('camFollow.x', getMidpointX('boyfriend') - 0)
        set('camFollow.y', getMidpointY('boyfriend') - 0)
        set('camFollow.x', getMidpointX('boyfriend') - 600)
        set('camFollow.y', getMidpointY('boyfriend') - 400)
    end

    if curStep == 1550 or curStep == 1582 or curStep == 1594 or curStep == 1614 or curStep == 1646 or curStep == 1662 or curStep == 1678 or curStep == 1710 or curStep == 1726 or curStep == 1742 or curStep == 1774 or curStep == 1790 then
        --setPropertyFromClass('flixel.FlxG', 'camera.zoom', .41)
        --set('camHUD.zoom', 1.01)
    end
end

function onBeatHit()
    if curStep >= 638 and curStep < 766 or curStep >= 1278 and curStep < 1528 or curStep >= 670 and curStep < 686 or curStep >= 1854 and curStep < 2110 then
        setPropertyFromClass('flixel.FlxG', 'camera.zoom', .4025)
        set('camHUD.zoom', 1.01)
	end
	
	if curStep >= 1534 and curStep < 1562 or curStep >= 1566 and curStep < 1624 or curStep >= 1630 and curStep < 1690 or curStep >= 1694 and curStep < 1754 or curStep >= 1758 and curStep < 1790 or curStep >= 608 and curStep < 609 or curStep >= 616 and curStep < 617 or curStep >= 624 and curStep < 625 or curStep >= 628 and curStep < 629 or curStep >= 632 and curStep < 633 or curStep >= 634 and curStep < 635 or curStep >= 636 and curStep < 637 or curStep >= 637 and curStep < 638 or curStep >= 638 and curStep < 639 or curStep >= 639 and curStep < 640 or curStep >= 640 and curStep < 641 then
        --setPropertyFromClass('flixel.FlxG', 'camera.zoom', .41)
        --set('camHUD.zoom', 1.01)
	end
end