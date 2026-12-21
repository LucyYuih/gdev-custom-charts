local Left_Color = "C353E3"
local Right_Color = "662C77"
local haveAndroidPad = true
function onCreatePost()
	setProperty('scoreTxt.visible', false)
	
	makeLuaText('NewScoreTxt', 'Score: 0 | Misses: 0 | Accurary: 0% · '..ratingFC, getPropertyFromClass('flixel.FlxG', 'width'),getProperty('scoreTxt.x'), getProperty('scoreTxt.y'))
	setTextSize('NewScoreTxt', 20)
	setObjectCamera('NewScoreTxt', 'hud')
	addLuaText('NewScoreTxt')
	setProperty('NewScoreTxt.antialiasing', true)
	
	makeLuaText('msTiming', 'ms', 0, 540, 320)
	setTextSize('msTiming', 30)
	setTextFont('msTiming', 'fevertown.ttf')
	addLuaText('msTiming')
	setObjectCamera('msTiming', 'hud')
	setProperty('msTiming.alpha', 0)
	setTextColor('msTiming', 'CC66FF')
	
	
	setProperty('timeBar.visible', false)
	setProperty('timeTxt.visible', false)
	setProperty('timeBarBG.visible', false)
	
	if downscroll then
        makeLuaSprite('black', nil, 350, 680)
        makeLuaSprite('gray', nil, 354, 684.25)
        makeLuaSprite('yellow', nil, 354, 684.25)

        addLuaSprite('black', true)
        addLuaSprite('gray', true)
        addLuaSprite('yellow', true)

        setObjectCamera('black', 'hud')
        setObjectCamera('gray', 'hud')
        setObjectCamera('yellow', 'hud')
        
        makeGraphic('black', 332, 330, '000000')
        makeGraphic('gray', 334, 334, '9900CC')
        makeGraphic('yellow', 334, 334, 'CC66FF')
        
        scaleObject('black', 1.73, .058)
        scaleObject('gray', 1.7, .030)
        scaleObject('yellow', 1.7, .030)
    else
        makeLuaSprite('black', nil, 350, 20)
        makeLuaSprite('gray', nil, 354, 24.25)
        makeLuaSprite('yellow', nil, 354, 24.25)

        addLuaSprite('black', true)
        addLuaSprite('gray', true)
        addLuaSprite('yellow', true)

        setObjectCamera('black', 'hud')
        setObjectCamera('gray', 'hud')
        setObjectCamera('yellow', 'hud')
        
        makeGraphic('black', 332, 330, '000000')
        makeGraphic('gray', 334, 334, '9900CC')
        makeGraphic('yellow', 334, 334, 'CC66FF')
        
        scaleObject('black', 1.73, .058)
        scaleObject('gray', 1.7, .030)
        scaleObject('yellow', 1.7, .030)
        
    end
    
    setProperty('gray.alpha', 0.6)
end

function onUpdate()
	if keyJustPressed('space') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
		characterPlayAnim('boyfriend', 'hey', true);
		setProperty('boyfriend.specialAnim', true);
		characterPlayAnim('dad', 'hey', true);
		setProperty('dad.specialAnim', true);
		characterPlayAnim('gf', 'cheer', true);
		setProperty('gf.specialAnim', true);
		
		
	end
	 
	if haveAndroidPad == true then
		if (getMouseY('camHUD') > 461 and getMouseY('camHUD') < 593) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mousePressed('left') then
			objectPlayAnimation('upPad', 'upP', true)
		else
			objectPlayAnimation('upPad', 'up', true)
		end
		
		if (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mousePressed('left') then
			objectPlayAnimation('leftPad', 'leftP', true)
			objectPlayAnimation('downPad', 'downP', true)
		else
			objectPlayAnimation('leftPad', 'left', true)
			objectPlayAnimation('downPad', 'down', true)
		end
	
		if (getMouseX('other') > 1148 and getMouseX('other') < 2750) and (getMouseY('other') > 580 and getMouseY('other') < 707) and mousePressed('left') then
			objectPlayAnimation('aPad', 'aP', true)
		else
			objectPlayAnimation('aPad', 'a', true)
		end
	
		if (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mousePressed('left') then
			objectPlayAnimation('rightPad', 'rightP', true)
		else
			objectPlayAnimation('rightPad', 'right', true)
		end
		
		if (getMouseX('camHUD') > 1024 and getMouseX('camHUD') < 1024+130) and (getMouseY('camHUD') > 580 and getMouseY('camHUD') < 580+127) and mousePressed('left') then
			objectPlayAnimation('bPad', 'bP', true)
			blackTween('Mainmenu')
		else
			objectPlayAnimation('bPad', 'b', true)
		end
		
		if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.B') then
			blackTween('Mainmenu')
		end
		
		setProperty('newMouse.visible', false)
	else
		setProperty('newMouse.visible', true)
	end
end

	--Credit to Enchantment187 for the Spacebar Hey Animation Thing

function onUpdatePost()
	setProperty('NewScoreTxt.scale.x', getProperty('scoreTxt.scale.x'))
    setProperty('NewScoreTxt.scale.y', getProperty('scoreTxt.scale.y'))
    
    scaleObject('yellow', 1.7 * getProperty("songPercent"), .030)
    
    local acc = rating * 100
    if hits < 1 then
    	setTextString('NewScoreTxt', 'Score: '..score..' | Misses: '..getProperty('songMisses')..' | Accurary: '..math.floor(acc*100)/100 .. '% · (SFC)')
    else
    	setTextString('NewScoreTxt', 'Score: '..score..' | Misses: '..getProperty('songMisses')..' | Accurary: '..math.floor(acc*100)/100 .. '% · ('..ratingFC..')')
    end
    
    for i = 0, getProperty('grpNoteSplashes.length')-1 do
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.x', -30)
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.y', -50)
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if not isSustainNote then
		songPosition = getPropertyFromClass('Conductor','songPosition')
		strumTime = getPropertyFromGroup('notes', id, 'strumTime')
		msTiming = string.format('%0.2f', songPosition - strumTime)
		
		setTextString('msTiming', msTiming..'ms')
		setProperty('msTiming.alpha', 1)
        setProperty('msTiming.scale.x', 1.072)
        setProperty('msTiming.scale.y', 1.072)
        doTweenX('BackToNormMSX', 'msTiming.scale', 1, 0.2)
        doTweenY('BackToNormMSY', 'msTiming.scale', 1, 0.2)
	end
	runTimer('LOLIDK', 1, 1)

    --This is for the coloring shit since the color of the MS Timing changes depending on the rating--

    if getProperty('sick') then
        setTextColor('msTiming', 'EC46B1')
else
    if getProperty('good') then
        setTextColor('msTiming', '9B55B5')
else
    if getProperty('bad') then
        setTextColor('msTiming', '7F5D94')
else
    if getProperty('shit') then
        setTextColor('msTiming', '7F5D94')
    end
end
end
end
end

--Aight time to test this bad boi and if it works and looks good then awesome - xdCallMeBOYFRIEND--

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'LOLIDK' then
        doTweenAlpha('LOLIDK', 'msTiming', 0, 0.5)
    end
end

function onEvent(name, value1, value2)
    if name == 'Change Character' then
        local boyfriendColR = getProperty('boyfriend.healthColorArray[0]')
        local boyfriendColG = getProperty('boyfriend.healthColorArray[1]')
        local boyfriendColB = getProperty('boyfriend.healthColorArray[2]')
        local boyfriendColFinal = string.format('%02x%02x%02x', boyfriendColR, boyfriendColG, boyfriendColB)
    
        setProperty('scoreTxt.color', getColorFromHex(boyfriendColFinal))
    end
end

function onCreate()
if buildTarget == 'android' then
makeAnimatedLuaSprite('leftPad', 'androidcontrols/Android', 0, 593)
			setObjectCamera('leftPad', 'other')
			addLuaSprite('leftPad', true)
			addAnimationByPrefix('leftPad', 'left', 'a1', 24, false)
			addAnimationByPrefix('leftPad', 'leftP', 'a2', 24, false)
			setProperty('leftPad.alpha', 0.7)
			setProperty('leftPad.color',getColorFromHex('FF00FF'))
end
end