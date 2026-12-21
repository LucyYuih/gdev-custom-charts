function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 384 and curStep < 448 then
    local currentBeat = (songPos / 1000)*(curBpm/120)
	   for i= 0,0 do
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=1,1 do
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=2,2 do
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=3,3 do
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
end
end