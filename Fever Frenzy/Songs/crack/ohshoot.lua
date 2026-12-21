
	function onStepHit()
	if difficulty == 2 then
	if curStep > 1279 and curStep < 1535 or curStep > 1663 and curStep < 1791 or curStep > 1855 then
	  function opponentNoteHit()
	    health = getProperty('health')
    if getProperty('health') > 0.42 then
        setProperty('health', health- 0.035);
	   end
    end
	end
	end
end