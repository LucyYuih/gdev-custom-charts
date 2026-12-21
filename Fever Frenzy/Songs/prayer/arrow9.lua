function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 640 and curStep < 656 or curStep >= 672 and curStep < 688 or curStep >= 704 and curStep < 720 or curStep >= 736 and curStep < 752 and curStep >= 1552 and curStep < 1568 or curStep >= 1584 and curStep < 1600 or curStep >= 1616 and curStep < 1632 or curStep >= 1648 and curStep < 1664 then
		local currentBeat = (songPos / 1000)*(curBpm/30)
		for i=0,7 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 20*math.sin((currentBeat+i*20)*math.pi), 0.15)
end

end
end