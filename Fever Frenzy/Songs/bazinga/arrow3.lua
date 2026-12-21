function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 512 and curStep < 768 or curStep >= 1024 and curStep < 1088 or curStep >= 1536 and curStep < 1598 then
		local currentBeat = (songPos / 1000)*(curBpm/120)
			for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)

end
end
end