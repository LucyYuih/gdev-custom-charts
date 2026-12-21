function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 520 and curStep < 632 then -- wind thing
 if curStep % 0.5 == 0 then
	local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=0,7 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)

noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 20*math.sin((currentBeat+i*50)*math.pi), 0.1)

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
end