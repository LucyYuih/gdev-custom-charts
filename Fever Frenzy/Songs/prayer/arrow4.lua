function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 256 and curStep < 376 or curStep >= 1424 and curStep < 1544 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=0,2 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 5*math.sin((currentBeat+i*35)*math.pi), 0.15)
end

end
end