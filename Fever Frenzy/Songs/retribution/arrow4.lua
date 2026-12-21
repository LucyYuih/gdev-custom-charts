function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 640 and curStep < 752 or curStep >= 768 and curStep < 880 or curStep >= 896 and curStep < 1112 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 15*math.sin((currentBeat+i*0.25)*math.pi), 0.1)
end

end
end