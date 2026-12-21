function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 784 and curStep < 1032 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
end
end