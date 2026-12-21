function onCreatePost()
    --variables
	Dodged = false;
    canDodge = false;
    DodgeTime = 0;
	
    makeAnimatedLuaSprite('shooting', 'characters/final', 1950 - 125, -450);
    addAnimationByPrefix('shooting', 'Robo Shoot00', 'Robo Shoot00', 24, true);
    addLuaSprite('shooting', true);
    setProperty('shooting.alpha', 0.00001);
end

function onEvent(name, value1, value2)
    if name == "Dodge_Event" then
    --Get Dodge time
    DodgeTime = (value1);
	
    --Make Dodge Sprite
	setProperty('dad.alpha', 0);
setProperty('shooting.alpha', 1);

	
	--Set values so you can dodge
    playSound('DODGE');
	canDodge = true;
	runTimer('Died', DodgeTime);
	
	end
end

function onUpdate()
   if canDodge == true and keyJustPressed('space') then
   
   Dodged = true;
   playSound('Dodged', 0.7);
   characterPlayAnim('boyfriend', 'dodge', true);
   setProperty('boyfriend.specialAnim', true);
   setProperty('dad.alpha', 1);
setProperty('shooting.alpha', 0);

   canDodge = false
   
   end
end

function onTimerCompleted(tag, loops, loopsLeft)
   if tag == 'Died' and Dodged == false then
   setProperty('health', 0);
   
   elseif tag == 'Died' and Dodged == true then
   Dodged = false
   
   end
end