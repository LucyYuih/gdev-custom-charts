function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.1 and curStep < 4 or curStep >= 16 and curStep < 20 or curStep >= 32 and curStep < 36 or curStep >= 48 and curStep < 52 then
		local currentBeat = (songPos / 1000)*(curBpm/40.5)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 12.5*math.sin((currentBeat+i*50)*math.pi), 0.2)
end
end
end