function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 632 and curStep < 640 then -- sonicsonic
	local currentBeat = (songPos / 1000)*(curBpm/240)
		for i=0,7 do

    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
	noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 50*math.sin((currentBeat+i*0.25)*math.pi), 0.1)


end
end
end