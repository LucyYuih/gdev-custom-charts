function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 8 and curStep < 12 or curStep >= 24 and curStep < 28 or curStep >= 40 and curStep < 44 or curStep >= 56 and curStep < 60 then
		local currentBeat = (songPos / 1000)*(curBpm/40.5)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 - 12.5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
end
end