function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 1680 and curStep < 1936 then
		local currentBeat = (songPos / 1000)*(curBpm/240)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 25*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end


end
end