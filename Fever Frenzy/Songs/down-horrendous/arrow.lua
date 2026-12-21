function onUpdate(elapsed)
songPos = getSongPosition()
 if curStep >= 0.01 and curStep < 1792 then -- down bad wave!!!
	local currentBeat = (songPos / 1000)*(curBpm/30)
		for i=0,0 do
    noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 30*math.sin((currentBeat+i*50)*math.pi), 0.1)
	end
	for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 30*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 30*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 30*math.sin((currentBeat+i*50)*math.pi), 0.1)

end
end
end