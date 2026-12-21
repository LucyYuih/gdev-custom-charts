function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.1 and curStep < 240 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=0,2 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 55*math.sin((currentBeat+i*15)*math.pi), 0.15)
end

end
end