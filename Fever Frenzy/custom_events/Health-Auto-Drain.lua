function onEvent(name, value1, value2)
	if name == "Health-Auto-Drain" then
	  if value1 == 'on' then
		if getProperty('health') > 0.2 then
	setProperty('health', getProperty('health')-0.001);
		runTimer('drain', 1.0);
        end
	  end
	  if value1 == 'off' then
		if getProperty('health') > 0.2 then
	setProperty('health', getProperty('health')-0.000000000001145141919810);
		runTimer('drain', 1.0);
        end
	  end
	  if value1 == 'onthedead' then
		function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.2 then
        setProperty('health', health- 0.010);
    end
end
	  end
	end
end
