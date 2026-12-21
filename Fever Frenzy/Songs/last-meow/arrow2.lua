function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.01 then
		local currentBeat = (songPos / 1000)*(curBpm/15)
		for i=0,2 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 15*math.sin((currentBeat+i*10)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 15*math.sin((currentBeat+i*10)*math.pi), 0.1)
end

end
end