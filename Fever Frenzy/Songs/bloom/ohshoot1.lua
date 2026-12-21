
	function onStepHit()
	health = getProperty('health')
	if difficulty == 2 then
	if curStep > 256 and curStep < 767 then
	  function opponentNoteHit()
	    
    if getProperty('health') > 0.28 then
        setProperty('health', health- 0.030);
	   end
    end
	end
		if curStep > 767 and curStep < 1023 then
	  function opponentNoteHit()
	    
    if getProperty('health') > 3.0 then
        setProperty('health', health- 0.040);
	   end
    end
	end
	if curStep > 767 and curStep < 1023 then
	    
    if getProperty('health') > 1.240 then
        setProperty('health', health- 0.10);
	   end
    end
		if curStep > 1023 then
	  function opponentNoteHit()
	    
    if getProperty('health') > 0.28 then
        setProperty('health', health- 0.022);
	   end
    end
	end
	end
end