function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 512 and curStep < 632 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
end
end