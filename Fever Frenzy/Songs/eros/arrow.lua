function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 248 and curStep < 256 then
	local currentBeat = (songPos / 1000)*(curBpm/120)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 - 200*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 - 200*math.sin((currentBeat+i*25)*math.pi), 0.1)

noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 - 200*math.sin((currentBeat+i*25)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 - 200*math.sin((currentBeat+i*25)*math.pi), 0.1)

    noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)


end
end
end