function onStepHit()
if curStep >= 1455 and curStep < 1460 or curStep >= 2864 and curStep < 2870 then
     if getProperty('health') > 0.05 then
	setProperty('health', getProperty('health')-0.400);
		runTimer('drain', 0.001);
end
end
end