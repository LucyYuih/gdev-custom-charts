function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 256 and curStep < 376 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end

    for i=4,4 do
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=5,5 do
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=6,6 do
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)
end
for i=7,7 do
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 10*math.sin((currentBeat+i*0.25)*math.pi), 0.2)



end

end
end