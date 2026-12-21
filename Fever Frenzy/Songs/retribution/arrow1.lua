function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.01 and curStep < 1376 then
		local currentBeat = (songPos / 1000)*(curBpm/45)
		for i=0,3 do
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 10*math.sin((currentBeat+i*50)*math.pi), 0.01)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 10*math.sin((currentBeat+i*50)*math.pi), 0.01)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 10*math.sin((currentBeat+i*50)*math.pi), 0.01)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 10*math.sin((currentBeat+i*50)*math.pi), 0.01)
end
end
end