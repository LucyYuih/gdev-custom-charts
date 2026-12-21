function onCreatePost()
	setProperty('camHUD.visible', false)
	setProperty('dad.x', -800)
	setProperty('scarlet.visible', false)
end

local allowCountdown = false

function onStartCountdown()
	if not allowCountdown then
	    setProperty('inCutscene', true);
	    allowCountdown = true;
	    
	    triggerEvent('Play Animation', 'arrive', 'dad');
	    doTweenX('dadX', 'dad', 350, 1.2, 'quadInOut')
	    runTimer('start', 1.8)
	    
		return Function_Stop;
	end
	return Function_Continue;
end
function onTimerCompleted(tag)
	if tag == 'start' then
		startCountdown()
		setProperty('camHUD.visible', true)
	end
end

function onUpdate()
	if getProperty('dad.animation.curAnim.name') == 'arrive' and getProperty('dad.animation.curAnim.curFrame') >= 35 then
		setProperty('scarlet.visible', true)
		objectPlayAnimation('scarlet', 'come', true)
	end
end