function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 128 and curStep < 624 or curStep >= 1152 and curStep < 1648 then
local currentBeat = (songPos / 1000)*(curBpm/120)
		for i=0,0 do
noteTweenX(defaultOpponentStrumX0, 0, defaultOpponentStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=1,1 do
noteTweenX(defaultOpponentStrumX1, 1, defaultOpponentStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=2,2 do
noteTweenX(defaultOpponentStrumX2, 2, defaultOpponentStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=3,3 do
noteTweenX(defaultOpponentStrumX3, 3, defaultOpponentStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)      
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)    
    
	
    
    
end
end
end