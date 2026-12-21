function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 1680 and curStep < 1936 then
		local currentBeat = (songPos / 1000)*(curBpm/240)
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
end
end