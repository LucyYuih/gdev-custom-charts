function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 248 and curStep < 256 then
	local currentBeat = (songPos / 1000)*(curBpm/120)
    for i=0,7 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 200*math.sin((currentBeat+i*25)*math.pi), 0.1)

noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 200*math.sin((currentBeat+i*25)*math.pi), 0.1)


noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 200*math.sin((currentBeat+i*25)*math.pi), 0.1)

noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 200*math.sin((currentBeat+i*25)*math.pi), 0.1)


    
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY1 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
    
	noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY3 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
	
    
	noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY1 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)
    
	noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY3 + 100*math.sin((currentBeat+i*50)*math.pi), 0.1)


end
end
end