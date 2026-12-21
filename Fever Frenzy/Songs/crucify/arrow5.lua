function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 1024 and curStep < 1154 then
local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=0,7 do        
    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 25*math.sin((currentBeat+i*5)*math.pi), 0.1)	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 - 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 - 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 - 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 - 25*math.sin((currentBeat+i*5)*math.pi), 0.1)
end
end
end