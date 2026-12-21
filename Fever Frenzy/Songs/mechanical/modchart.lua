function start (song)
--setCamZoom(1)

end

function onUpdatePost(elapsed)
songPos = getSongPosition()
if curStep == 48 or curStep == 52 or curStep == 54 or curStep == 56 or curStep == 912 or curStep == 916 or curStep == 918 or curStep == 920 then
	--setCamZoom(0.73) NO BAD VORTMITE NO ADDING IT BACK
	setHudZoom(1.03)
end

if curStep >= 0 and curStep < 4 then
	local currentBeat = (songPos / 1000)*(bpm/240)
		for i=4,7 do
			setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 1000 * math.sin((currentBeat + 0*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 1000 * math.sin((currentBeat + 1*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 1000 * math.sin((currentBeat + 2*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 1000 * math.sin((currentBeat + 3*50) * math.pi))
		for i=0,3 do
			setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 450 * math.sin((currentBeat + 4*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 450 * math.sin((currentBeat + 5*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 450 * math.sin((currentBeat + 6*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 450 * math.sin((currentBeat + 7*50) * math.pi))	
	end
	end
	end

if curStep >= 60 and curStep < 66 then
	local currentBeat = (songPos / 1000)*(bpm/120)
		for i=0,3 do
			setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + -500 * math.sin((currentBeat + 0*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + -500 * math.sin((currentBeat + 1*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + -500 * math.sin((currentBeat + 2*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + -500 * math.sin((currentBeat + 3*50) * math.pi))
	end
	end

if curStep == 66 then
	strumLine1Visible = false
end

if curStep >= 60 and curStep < 66 then
	local currentBeat = (songPos / 1000)*(bpm/240)
		for i=4,7 do
			setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + -838 * math.sin((currentBeat + 4*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + -838 * math.sin((currentBeat + 5*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + -838 * math.sin((currentBeat + 6*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + -838 * math.sin((currentBeat + 7*50) * math.pi))	
	end
	end

if curStep == 128 then
local currentBeat = (songPos / 1000)*(bpm/30)
		for i=0,7 do
		tweenPosXAngle(i, _G['defaultStrum'..i..'X'], 0, 0.1, 'setDefault')
		tweenPosYAngle(i, _G['defaultStrum'..i..'Y'], 0, 0.1, 'setDefault')
		strumLine1Visible = true
	end
	end
end

function onBeatHit(beat)
if curStep >= 48 and curStep < 384 or curStep >= 510 and curStep < 635 or curStep >= 766 and curStep < 894 or curStep >= 926 and curStep < 1278 or curStep >= 1282 and curStep < 1646 then
	--setCamZoom(0.73)
	setHudZoom(1.03)
end

if curStep >= 384 and curStep < 506 or curStep >= 638 and curStep < 762 or curStep >= 1646 and curStep < 1656 then
	--setCamZoom(0.71)
	setHudZoom(1.01)
end

if curStep >= 128 and curStep < 384 or curStep >= 512 and curStep < 624 or curStep >= 768 and curStep < 896 or curStep >= 928 and curStep < 1648 then
	local currentBeat = (songPos / 1000)*(bpm/120)
			setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 25 * math.sin((currentBeat + 0*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 25 * math.sin((currentBeat + 1*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 25 * math.sin((currentBeat + 2*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 25 * math.sin((currentBeat + 3*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 25 * math.sin((currentBeat + 4*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 25 * math.sin((currentBeat + 5*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 25 * math.sin((currentBeat + 6*50) * math.pi))
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 25 * math.sin((currentBeat + 7*50) * math.pi))
	end
	end

function stepHit (step) -- do nothing

end

function setCamZoom(a)
	setProperty('camGame.zoom', a)
end

function setHudZoom(a)
	setProperty('camHUD.zoom', a)
end

function setActorX(a, b)
	if n == 1 then
	setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + a)
	end
	if b == 2 then
	setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + a)
	end
	if b == 3 then
	setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + a)
	setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + a)
	end
end

function tweenPosXAngle(o, b, d, n, idk)
	if idk == 'setDefault' then
	setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0)
	setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1)
	setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2)
	setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3)
	setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0)
	setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1)
	setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2)
	setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3)
	setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0)
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1)
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2)
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3)
	setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0)
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1)
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2)
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3)
end
end