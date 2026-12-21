function onUpdate(elapsed)
songPos = getSongPosition()
 if curStep >= 28 and curStep < 32 or curStep >= 36 and curStep < 40 or curStep >= 92 and curStep < 96 or curStep >= 100 and curStep < 104 or curStep >= 156 and curStep < 160 or curStep >= 164 and curStep < 168 or curStep >= 220 and curStep < 224 or curStep >= 228 and curStep < 232 or curStep >= 540 and curStep < 544 or curStep >= 548 and curStep < 552 or curStep >= 604 and curStep < 608 or curStep >= 612 and curStep < 616 or curStep >= 924 and curStep < 928 or curStep >= 932 and curStep < 936 or curStep >= 988 and curStep < 992 or curStep >= 996 and curStep < 1000 or curStep >= 1052 and curStep < 1056 or curStep >= 1060 and curStep < 1064 or curStep >= 1116 and curStep < 1120 or curStep >= 1124 and curStep < 1128 or curStep >= 1180 and curStep < 1184 or curStep >= 1188 and curStep < 1192 or curStep >= 1244 and curStep < 1248 or curStep >= 1252 and curStep < 1256 then
	local currentBeat = (songPos / 1000)*(curBpm/60)
	for i=0,3 do
	noteTweenY('defaultPlayerStrumY0', 4, defaultPlayerStrumY0 - 5 - 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultPlayerStrumY2', 6, defaultPlayerStrumY2 - 5 - 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
	
    noteTweenY('defaultOpponentStrumY0', 0, defaultOpponentStrumY0 - 5 - 50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultOpponentStrumY2', 2, defaultOpponentStrumY2 - 5 - 50*math.sin((currentBeat+i*25)*math.pi), 0.05)

    for i=4,7 do
	noteTweenY('defaultPlayerStrumY1', 5, defaultPlayerStrumY0 + 5 +50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultPlayerStrumY3', 7, defaultPlayerStrumY2 + 5 +50*math.sin((currentBeat+i*25)*math.pi), 0.05)
	
    noteTweenY('defaultOpponentStrumY1', 1, defaultOpponentStrumY0 + 5 +50*math.sin((currentBeat+i*25)*math.pi), 0.05)
    noteTweenY('defaultOpponentStrumY3', 3, defaultOpponentStrumY2 + 5 +50*math.sin((currentBeat+i*25)*math.pi), 0.05)
end
end
end
end