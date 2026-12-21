function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 1152 and curStep < 1408 or curStep >= 1664 and curStep < 1920 then
		local currentBeat = (songPos / 1000)*(curBpm/240)
			for i=4,6 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=5,7 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=0,2 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
end
for i=1,3 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)

end
end
end