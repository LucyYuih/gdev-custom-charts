function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 1108 and curStep < 1111 or curStep >= 1120 and curStep < 1128 or curStep >= 1134 and curStep < 1138 or curStep >= 1142 and curStep < 1168 or curStep >= 1237 and curStep < 1240 or curStep >= 1244 and curStep < 1269 then
		local currentBeat = (songPos / 1000)*(curBpm/10)
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.03)
end
end
end