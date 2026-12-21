function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 520 and curStep < 632 then -- wind thing
 if curStep % 0.6 == 0 then
	local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=0,7 do

    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
	noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)

end
end
end
end