
function opponentNoteHit()
if difficulty == 2 then
    health = getProperty('health')
	function onStepHit()
	if curStep > 832 and curStep < 1088 then
    if getProperty('health') > 0.42 then
        setProperty('health', health- 0.010);
    end
	end
	if curStep > 1344 and curStep < 1472 then
    if getProperty('health') > 0.20 then
        setProperty('health', health- 0.020);
    end
	end
	end
end
end