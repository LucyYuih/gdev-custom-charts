function onUpdate(elapsed)
songPos = getSongPosition()
 if curStep >= 1792 and curStep < 1800 then -- move out move ou
	local currentBeat = (songPos / 1000)*(curBpm/240)
		for i=0,3 do
    noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 -600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 -600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 -600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 -600*math.sin((currentBeat+i*50)*math.pi), 0.5)
        for i=4,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 600*math.sin((currentBeat+i*50)*math.pi), 0.5)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 600*math.sin((currentBeat+i*50)*math.pi), 0.5)


end
end
end
end