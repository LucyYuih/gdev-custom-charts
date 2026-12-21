function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 384 and curStep < 616 then
		local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=4,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 10*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 10*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 10*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 10*math.sin((currentBeat+i*50)*math.pi), 0.1)
end

end
end