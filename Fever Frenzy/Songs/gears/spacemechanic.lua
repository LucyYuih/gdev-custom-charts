function onCreatePost()
	math.randomseed(os.time())
	
	onAttack()
	
	randomStep1 = getRandomNumber(10, 832)
	randomStep2 = getRandomNumber(10, 823)
	randomStep3 = getRandomNumber(10, 832)
	randomStep4 = getRandomNumber(10, 832)
	randomStep5 = getRandomNumber(10, 832)
end

local randomNumberList = {}

function getRandomNumber(mini, max)
	randomNumber = math.random(mini, max)
	for i = 1, #randomNumberList do
		if randomNumber ~= randomNumberList[i] then
			table.insert(randomNumberList, randomNumber)
			return randomNumber
		else
			getRandomNumber(mini, max)
		end
	end
end

function onAttack()
	Dodged = false;
	canDodge = false;
	DodgeTime = 0;

    makeAnimatedLuaSprite('shooting', 'characters/final', 1950 - 125, -450);
    addAnimationByPrefix('shooting', 'Robo Shoot00', 'Robo Shoot00', 24, true);
    addLuaSprite('shooting', true);
    setProperty('shooting.alpha', 0.00001);

end

function onUpdate()
	if canDodge == true and keyJustPressed('space') or ((getMouseY('camHUD') > 593 and getMouseY('camHUD') < 720) and (getMouseX('camHUD') > 0 and getMouseX('camHUD') < 132) and mouseClicked('left')) then
   
		Dodged = true;
		characterPlayAnim('boyfriend', 'dodge', true);
		setProperty('boyfriend.specialAnim', true);
		setProperty('dad.alpha', 1);
		setProperty('shooting.alpha', 0);

		canDodge = false
	end
end

function onEvent(name)
	if name == "DodgeEvent" then
    	DodgeTime = (0.2);
	
		setProperty('dad.alpha', 0);
		setProperty('shooting.alpha', 1);

	    playSound('DODGE');
		canDodge = true;
		runTimer('Died', DodgeTime);
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
health = getProperty('health')
	if tag == 'Died' and Dodged == false then
		setProperty('health', health- 0.2);
		runTimer('health', 0.1, 1145);
	elseif tag == 'Died' and Dodged == true then
		Dodged = false
   	end
	
	if tag == 'health' and Dodged == false then
	setProperty('health', health- 0.1);
	elseif tag == 'health' and Dodged == true then
		Dodged = false
		cancelTimer('health')
	end
end

function onStepHit()
health = getProperty('health')
	if difficulty == 2 then
		if curStep == (randomStep1 or randomStep2 or randomStep3 or randomStep4 or randomStep5) then
			triggerEvent('DodgeEvent', '', '');
		end
	end
end
  