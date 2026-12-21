function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 384 and curStep < 448 then
    local currentBeat = (songPos / 1000)*(curBpm/120)
			for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
end
end