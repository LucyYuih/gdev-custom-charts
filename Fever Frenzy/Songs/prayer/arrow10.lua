function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 768 and curStep < 784 then
		local currentBeat = (songPos / 1000)*(curBpm/5)
		for i=0,3 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.01)
end

end
end