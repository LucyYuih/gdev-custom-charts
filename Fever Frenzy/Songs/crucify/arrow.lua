function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.01 and curStep < 12 or curStep >= 16 and curStep < 28 or curStep >= 32 and curStep < 44 or curStep >= 48 and curStep < 60 or curStep >= 64 and curStep < 76 or curStep >= 80 and curStep < 92 or curStep >= 96 and curStep < 108 or curStep >= 112 and curStep < 124 or curStep >= 2176 and curStep < 2188 or curStep >= 2192 and curStep < 2204 or curStep >= 2208 and curStep < 2220 or curStep >= 2224 and curStep < 2236 or curStep >= 2240 and curStep < 2252 or curStep >= 2256 and curStep < 2268 or curStep >= 2272 and curStep < 2284 or curStep >= 2288 and curStep < 2300 then
local currentBeat = (songPos / 1000)*(curBpm/60)
		for i=4,4 do
noteTweenX(defaultPlayerStrumX0, 4, defaultPlayerStrumX0 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=5,5 do
noteTweenX(defaultPlayerStrumX1, 5, defaultPlayerStrumX1 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=6,6 do
noteTweenX(defaultPlayerStrumX2, 6, defaultPlayerStrumX2 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
 noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
 end
for i=7,7 do
noteTweenX(defaultPlayerStrumX3, 7, defaultPlayerStrumX3 + 25*math.sin((currentBeat+i*50)*math.pi), 0.1)
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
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
noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY0 + 5*math.sin((currentBeat+i*0.25)*math.pi), 0.05)    
   	
    
    

	
    
   
	

end
end
end