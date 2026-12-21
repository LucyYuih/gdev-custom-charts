function onUpdate(elapsed)
songPos = getSongPosition()
if curStep >= 0.1 then
local currentBeat = (songPos / 1000)*(curBpm/65)
		for i=4,4 do
noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=5,5 do
noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=6,6 do
noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=7,7 do
noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
 for i=0,0 do
 noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
 end
for i=1,1 do
noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=2,2 do
noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)
end
for i=3,3 do 
  
    
    	
 noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 + 8*math.sin((currentBeat+i*0.25)*math.pi), 0.05)  
    
	
    
    
    
end
end
end