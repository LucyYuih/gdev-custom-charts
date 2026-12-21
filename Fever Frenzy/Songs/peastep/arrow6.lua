function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 48 and curStep < 64 or curStep >= 112 and curStep < 128 or curStep >= 944 and curStep < 960 or curStep >= 1008 and curStep < 1024 or curStep >= 1200 and curStep < 1216 or curStep >= 1264 then
	local currentBeat = (songPos / 1000)*(curBpm/120)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)

noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 - 50*math.sin((currentBeat+i*50)*math.pi), 0.05)


end
end
end