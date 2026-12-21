local jsonName = {'bf-bday', 'bf-ceabun', 'bf-cedar', 'bf-doodle', 'bf-nun', 'bf-flu', 'bf-mcdietis', 'bf-minus', 'bf-sus', 'bf-mtale', 'bf-shelter', 'bf-skelly', 'bf-soul', 'bf-tanner', 'bf-teasar', 'jsjdjd'}
local imageName = {'bday', 'ceabun', 'CedarHD', 'doodle', 'nun', 'flu', 'mcdietis', 'minus', 'mongus', 'mtale', 'shelter', 'skelly', 'soulsplit', 'tanner', 'teasar'}
local xmlName = {'fever idle0', 'idle0', 'CEDAR IDLE0', 'sketch fever idle0', 'fever idle0', 'fever idle0', 'fever idle0', 'mfever idle0', 'mong idle0', 'mtaleidle0', 'idle0', 'FSkell idle0', 'fever idle0', 'fever idle0', 'fever idle0'}
local heyxmlName = {'fever hey0', 'hey0', 'CEDAR HEY0', 'sketch fever hey0', 'fever hey0', 'fever hey0', 'fever hey0', 'mfever hey0', 'mong hey0', 'mtalehey0', 'hey0', 'FSkell hey0', 'fever hey0', 'fever hey0', 'fever idle0'}
local charOffsetX = {0,0,0,50,0,0,0,-125,-50,0,0,0,0,0,0,0}
local charOffsetY = {-25,-75,-100,25,-25,-25,-25,-25,175,-15,50,0,-25,-25,0,0}
local heyOffsetX = {0,-150,-50,0,0,0,0,0,0,0,0,0,-80,0,0,0}
local heyOffsetY = {0,0,0,0,0,0,0,0,0,0,0,-50,0,0,0,0}
local choose = 1

function onStartCountdown()
	if not allowCountdown and not seenCutscene then
	    setProperty('inCutscene', true);
	    allowCountdown = true;
	    
	    playMusic('freakyMenu', 1)
	    
	    makeLuaSprite('locker', 'costumeMenu/locker', 0, 0);
		scaleObject('locker', 1280/1920, 720/1080);
		setObjectCamera('locker', 'other')
		addLuaSprite('locker', false);
		
		makeLuaSprite('lockerBorder', 'costumeMenu/lockerBorder', 0, 0);
		scaleObject('lockerBorder', 1, 1);
		setObjectCamera('lockerBorder', 'other')
		addLuaSprite('lockerBorder', true);
	    
	    makeLuaSprite('loading', 'costumeMenu/lockerLoading', 0, 0);
		scaleObject('loading', 1, 1);
		setObjectCamera('loading', 'other')
		addLuaSprite('loading', true);
		runTimer('startLoading', 1)
		runTimer('endLoading', 1.5)
		runTimer('playidle', 0.75, 0)
		
		addAndroidPad()
		return Function_Stop;
	end
	return Function_Continue;
end

function onTimerCompleted(tag)
	if tag == 'startLoading' then
		for i = 1, #jsonName do
	    	makeAnimatedLuaSprite(jsonName[i], 'characters/costumes/'..imageName[i], 470+charOffsetX[i], 200+charOffsetY[i])
			setObjectCamera(jsonName[i], 'other')
			addLuaSprite(jsonName[i], false)
			scaleObject(jsonName[i], 0.7, 0.7);
			addAnimationByPrefix(jsonName[i], 'idle', xmlName[i], 24, false)
			addAnimationByPrefix(jsonName[i], 'hey', heyxmlName[i], 24, false) 
			setProperty(jsonName[i]..'.visible', false)
		end
	end
	
	if tag == 'endLoading' then
		doTweenAlpha('loading', 'loading', 0, 0.5)
	end
	
	if tag == 'playidle' then
		for i = 1, #jsonName do
			objectPlayAnimation(jsonName[i], 'idle', true)
			setProperty(jsonName[i]..'.offset.x', 50)
			setProperty(jsonName[i]..'.offset.y', 100)
		end
	end
end

function onUpdate()
	if (getMouseY('camHUD') > 0 and getMouseY('camHUD') < 75) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 75) and mouseClicked('left') then--按左上角退出
		endSong()
	end
	
	if (getMouseY('camHUD') > 0 and getMouseY('camHUD') < 75) and (getMouseX('camHUD') > 1205 and getMouseX('camHUD') < 1280) and mouseClicked('left') then--右上角重开
		restartSong()
	end
	for i = 1, #jsonName do
		setProperty(jsonName[i]..'.visible', false)
	end
	
	if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
		choose = choose-1
	end
	if keyJustPressed('left') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 132 and getMouseX('camHUD') < 264) and mouseClicked('left')) then
		choose = choose+1
	end
	if keyJustPressed('space') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 1148 and getMouseX('camHUD') < 1280) and mouseClicked('left')) then
		setProperty(jsonName[choose]..'.offset.x', 50-heyOffsetX[choose])
		setProperty(jsonName[choose]..'.offset.y', 100-heyOffsetY[choose])
		objectPlayAnimation(jsonName[choose], 'hey', true)
		if choose == #jsonName then
			setDataFromSave('Costumes', 'Custom', false)
		else
			setDataFromSave('Costumes', 'Custom', true)
			setDataFromSave('Costumes', 'skin', 'costumes/'..jsonName[choose])
		end
		playSound('select', 1)
	end
	if keyJustPressed('pause') then
		endSong()
	end
	if choose == 0 then
		choose = #jsonName
	end
	if choose > #jsonName then
		choose = 1
	end
	debugPrint(choose)
end

function onUpdatePost()
	setProperty(jsonName[choose]..'.visible', true)
	
	if (getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mousePressed('left') then
		objectPlayAnimation('leftPad', 'leftP', true)
	else
		objectPlayAnimation('leftPad', 'left', true)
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
		endSong()
	else
		objectPlayAnimation('bPad', 'b', true)
	end
end

function addAndroidPad()
	if buildTarget == 'android' then
		makeAnimatedLuaSprite('leftPad', 'androidcontrols/Android', 0, 593)
		setObjectCamera('leftPad', 'other')
		addLuaSprite('leftPad', true)
		addAnimationByPrefix('leftPad', 'left', 'left1', 24, false)
		addAnimationByPrefix('leftPad', 'leftP', 'left2', 24, false)
		setProperty('leftPad.color',getColorFromHex('FF00FF'))
		
		makeAnimatedLuaSprite('rightPad', 'androidcontrols/Android', 132, 593)
		setObjectCamera('rightPad', 'other')
		addLuaSprite('rightPad', true)
		addAnimationByPrefix('rightPad', 'right', 'right1', 24, false)
		addAnimationByPrefix('rightPad', 'rightP', 'right2', 24, false)
		setProperty('rightPad.color',getColorFromHex('FF0000'))
	
		makeAnimatedLuaSprite('aPad', 'androidcontrols/Android', 1148, 593)
		setObjectCamera('aPad', 'other')
		addLuaSprite('aPad', true)
		addAnimationByPrefix('aPad', 'a', 'a1', 24, false)
		addAnimationByPrefix('aPad', 'aP', 'a2', 24, false)
		setProperty('aPad.color',getColorFromHex('FF0000'))
		
		makeAnimatedLuaSprite('bPad', 'androidcontrols/Android', 1024, 593)
		setObjectCamera('bPad', 'other')
		addLuaSprite('bPad', true)
		addAnimationByPrefix('bPad', 'b', 'b1', 24, false)
		addAnimationByPrefix('bPad', 'bP', 'b2', 24, false)
		setProperty('bPad.color',getColorFromHex('FFCB00'))
	end
end