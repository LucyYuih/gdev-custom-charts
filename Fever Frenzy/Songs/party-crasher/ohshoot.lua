function onStepHit()
if difficulty == 2 then
if curStep > 639 and curStep < 1031 then
function onUpdate(elapsed)
     if getProperty('health') > 0.25 then
	setProperty('health', getProperty('health')-0.00225);
		runTimer('drain', 0.20);
end
end
end
if curStep > 1031 then
function onUpdate(elapsed)
	setProperty('health', getProperty('health')-0.0030);
		runTimer('drain', 1.25);
	if keyJustPressed('space') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
        if getProperty('health') < 0.85 then
		setProperty('health', getProperty('health')+0.125);
		end
	end
end
end
end
end