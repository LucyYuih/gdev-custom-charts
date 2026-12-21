function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 512 and curStep < 632 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 3*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end


end
end