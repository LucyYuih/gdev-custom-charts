function onUpdate(elapsed)
songPos = getSongPosition()
 if curStep >= 256 and curStep < 376 or curStep >= 1424 and curStep < 1544 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
	for i=0,3 do
	noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)

    for i=4,7 do
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
	
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.15)
end
end
end
end