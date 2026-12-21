function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 456 and curStep < 504 then
    local currentBeat = (songPos / 1000)*(curBpm/120)
			for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 5*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
end
end