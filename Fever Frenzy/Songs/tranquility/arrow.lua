function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0 then
	local currentBeat = (songPos / 1000)*(curBpm/240)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1) 
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 +10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 +10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 +10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 +10*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end


end
end