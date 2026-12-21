function onSongStart(song)
	showOnlyStrums = true
	strumLine1Visible = false
	strumLine2Visible = false
end

function onUpdatePost(elapsed)
	songPos = getSongPosition()
	if curStep == 0 then
		setHudZoom(1)
	end

	if curStep >= 128 and curStep < 130 then
		strumLine2Visible = true
		setCamZoom(0.65)
	end
	
	if curStep >= 128 and curStep < 152 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 152 and curStep < 160 then
	local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 50 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 50 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 160 and curStep < 184 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 184 and curStep < 192 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + -50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + -50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + -50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + -50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + -50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + -50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + -50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + -50 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + -50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + -50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + -50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + -50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + -50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + -50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + -50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + -50 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep == 192 then
		strumLine1Visible = true
	end


	if curStep >= 192 and curStep < 216 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 216 and curStep < 224 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 50 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 50 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 224 and curStep < 248 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 12 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 12 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 12 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 12 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 12 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 12 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 12 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 12 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 248 and curStep < 256 then
		local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 50 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 50 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 50 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 50 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 50 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 50 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 50 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 50 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 5 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 5 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 5 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 5 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 5 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 5 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 5 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 5 * math.cos((currentBeat + 7*0.25) * math.pi))
	end


	if curStep == 256 or curStep == 624 or curStep == 888 or curStep == 1776 or curStep == 2048 then
		local currentBeat = (songPos / 1000)*(bpm/120)
		for i=0, 7 do
			tweenPosXAngle(i, _G['defaultStrumX'..i], 0, 0.6, 'setDefault')
			tweenPosYAngle(i, _G['defaultStrumY'..i], 0, 0.6, 'setDefault')
		end
	end


	if curStep == 257 then
		showOnlyStrums = false
	end


	if curStep == 322 or curStep == 1346 or curStep == 1858 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 326 or curStep == 1350 or curStep == 1862 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 330 or curStep == 1354 or curStep == 1866 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 334 or curStep == 1358 or curStep == 1870 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 338 or curStep == 1362 or curStep == 1874 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 342 or curStep == 1366 or curStep == 1878 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 346 or curStep == 1370 or curStep == 1882 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep == 350 or curStep == 1374 or curStep == 1886 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end


	if curStep >= 384 and curStep < 512 or curStep >= 640 and curStep < 768 or curStep >= 1408 and curStep < 1536 then
	local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 30 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 30 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 30 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 30 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 30 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 30 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 30 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 30 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 512 and curStep < 624 or curStep >= 768 and curStep < 888 or curStep >= 1536 and curStep < 1664 then
	local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 10 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 10 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 10 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 10 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 10 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 10 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 10 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 10 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 1664 and curStep < 1728 then
	local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 20 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 20 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 20 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 20 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 20 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 20 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 20 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 20 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 20 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 20 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 20 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 20 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 20 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 20 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 20 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 20 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep >= 1728 and curStep < 1776 then
	local currentBeat = (songPos / 1000)*(bpm/60)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 10 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 10 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 10 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 10 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 10 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 10 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 10 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 10 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 10 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 10 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 10 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 10 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 10 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 10 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 10 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 10 * math.cos((currentBeat + 7*0.25) * math.pi))
	end



	if curStep >= 896 and curStep < 1152 or curStep >= 1920 and curStep < 2048 then
	local currentBeat = (songPos / 1000)*(bpm/240)
		setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + 25 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + 25 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + 25 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + 25 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + 25 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + 25 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + 25 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + 25 * math.cos((currentBeat + 7*0.25) * math.pi))
		
		setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + 10 * math.cos((currentBeat + 0*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + 10 * math.cos((currentBeat + 1*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + 10 * math.cos((currentBeat + 2*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + 10 * math.cos((currentBeat + 3*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + 10 * math.cos((currentBeat + 4*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + 10 * math.cos((currentBeat + 5*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + 10 * math.cos((currentBeat + 6*0.25) * math.pi))
		setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + 10 * math.cos((currentBeat + 7*0.25) * math.pi))
	end

	if curStep == 1152 then
		showOnlyStrums = true
		strumLine1Visible = false
		strumLine2Visible = false
	end

	if curStep == 1920 then
		showOnlyStrums = true
		strumLine2Visible = false
	end

	if curStep == 2048 then
		strumLine1Visible = false
		showOnlyStrums = false
	end

	if curStep == 2072 then
		showOnlyStrums = true
	end


	if curStep == 1280 then
		showOnlyStrums = false
		strumLine1Visible = true
		strumLine2Visible = true
		local currentBeat = (songPos / 1000)*(bpm/120)
		for i=0, 7 do
			tweenPosXAngle(i, _G['defaultStrumX'..i], 0, 0.6, 'setDefault')
			tweenPosYAngle(i, _G['defaultStrumY'..i], 0, 0.6, 'setDefault')
		end
	end

	if curStep >= 1392 and curStep < 1404 then
		setCamZoom(0.7)
		showOnlyStrums = true
		strumLine1Visible = false
		strumLine2Visible = false
	end

	if curStep == 1404 then
		showOnlyStrums = false
		strumLine1Visible = true
		strumLine2Visible = true
	end
end


function onBeatHit(beat)
	if curStep >= 256 and curStep < 350 or curStep >= 1280 and curStep < 1374 or curStep >= 1792 and curStep < 1886 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end

	if curStep >= 384 and curStep < 622 or curStep >= 1024 and curStep < 1150 then
		setCamZoom(0.525)
		setHudZoom(1.025)
	end
end

function onStepHit(step)
	if curStep >= 352 and curStep < 367 or curStep >= 1376 and curStep < 1391 or curStep >= 1888 and curStep < 1903 then
		setCamZoom(0.51)
		setHudZoom(1.01)
	end
	
	if curStep == 10 then
		makeLuaText('watermark', "WARNING!\nThis song has special effects which includes\na small brief pattern of flashing lights.", 0, 245, 475);
                    setTextSize('watermark', 30);
                    addLuaText('watermark');
	end
	if curStep == 75 or curStep == 2115 then
		makeLuaText('watermark', "", 0, 245, 475);
                    setTextSize('watermark', 30);
                    addLuaText('watermark');
	end
	
	if curStep == 2081 then
		makeLuaText('watermark', "Taki, we officially welcome you to FeverTown church.", 0, 165, 475);
                    setTextSize('watermark', 30);
                    addLuaText('watermark');
	end
	
	if curStep == 384 then
		changeColor('black')
	end
	
	if curStep == 496 or curStep == 624 then
		flash('white')
	end
	
	if curStep == 500 or curStep == 628 then
		flash('black')
	end
	
	if curStep == 504 or curStep == 632 then
		flash('white')
	end
	
	if curStep == 508 then
		flash('black')
	end
	
	if curStep == 512 then
		changeColor('white')
		setProperty('gf.visible', false)
	end
	
	if curStep == 636 then
		changeColor('black')
		setProperty('boyfriend.visible', false)
		triggerEvent('Camera Follow Pos', '100', '500')
	end
	
	if curStep == 700 then
		setProperty('boyfriend.visible', true)
		setProperty('gf.visible', true)
		setProperty('dad.visible', false)
		changeColor('white')
		triggerEvent('Camera Follow Pos', '', '')
		setProperty('defaultCamZoom',1.2)
	end
	
	if curStep == 640 then
		doTweenZoom('idkLOL1', 'camGame', 0.75, 6)
		setProperty('defaultCamZoom', 0.85)
	end
	
	if curStep == 760 then
		doTweenZoom('idkLOL2', 'camGame', 2.5, 0.75)
		setProperty('dad.visible', true)
		setProperty('defaultCamZoom', 2.5)
	end
	
	if curStep == 768 then
		doTweenZoom('idkLOL3', 'camGame', 1.35, 0.75)
		setProperty('boyfriend.visible', false)
		triggerEvent('Camera Follow Pos', '100', '500')
		setProperty('gf.visible', false)
		setProperty('defaultCamZoom', 0.75)
	end
	
	if curStep == 828 then
		setProperty('boyfriend.visible', true)
		setProperty('boyfriend.x', -800)
		doTweenZoom('idkLOL3', 'camGame', 0.55, 6)
		setProperty('defaultCamZoom', 0.55)
	end
	
	if curStep == 888 then
		doTweenAlpha('mdndnd', 'WTF', 1, 0.25)
	end
	
	if curStep == 890 then
		changeColor('normal')
	end
	
	if curStep == 896 then
		doTweenAlpha('mdndnd', 'WTF', 0, 0.15)
	end
	
	if curStep == 1231 then
		setProperty('WTF.alpha', 1)
		changeColor('black')
		setProperty('boyfriend.x', 1270)
	end
	
	if curStep == 1280 then
		setProperty('WTF.alpha', 0)
		triggerEvent('Screen Shake', '0.35, 0.02', '0.35, 0.02')
		setProperty('boyfriend.x', 1270)--idk why i use it many times
	end
	
	if curStep == 1392 then
		changeColor('white')
		setProperty('dad.visible', false)
		setProperty('boyfriend.visible', false)
		setProperty('gf.visible', false)
		setProperty('boyfriend.x', 1270)
	end
	
	if curStep >= 1407 and curStep < 1664 then
		setProperty('dad.x', getProperty('dad.x') - 1)
		setProperty('boyfriend.x', getProperty('boyfriend.x') - 2.5)
		if curStep == 1407 then
			setProperty('dad.visible', true)
			setProperty('boyfriend.visible', true)
			setProperty('cameraSpeed', 1919810*114514)
			setProperty('boyfriend.x', 1270)
			setProperty('defaultCamZoom', 1.1)
		end
		if curStep == 1408 or curStep == 1536 then
			triggerEvent('Camera Follow Pos', '100', '500')
		end
		if curStep == 1472 or curStep == 1600 then
			triggerEvent('Camera Follow Pos', '1100', '1000')
		end
	end
	if curStep == 1664 then
		setProperty('dad.x', 1270)
		setProperty('dad.y', 750)
		setProperty('dad.alpha', 0.5)
	end
	
	if curStep == 1728 then
		setProperty('dad.alpha', 0)
	end
	
	if curStep == 1784 then
		doTweenAlpha('mdndnd', 'WTF', 1, 0.25)
	end
	
	if curStep == 1788 then
		changeColor('normal')
	end
	
	if curStep == 1792 then
		doTweenAlpha('mdndnd', 'WTF', 0, 0.25)
		setProperty('defaultCamZoom', 0.55)
		setProperty('cameraSpeed', 1)
	end
end

function onCreate()
	removeLuaScript('scripts/FeverUI')
end

function onUpdate()
	if strumLine1Visible == true then
		setPropertyFromGroup('strumLineNotes', 0, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 1, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 2, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 3, 'visible', true)
	elseif strumLine1Visible == false then
		setPropertyFromGroup('strumLineNotes', 0, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 1, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 2, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 3, 'visible', false)
	end
	
	if strumLine2Visible == true then
		setPropertyFromGroup('strumLineNotes', 4, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 5, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 6, 'visible', true)
		setPropertyFromGroup('strumLineNotes', 7, 'visible', true)
	elseif strumLine2Visible == false then
		setPropertyFromGroup('strumLineNotes', 4, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 5, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 6, 'visible', false)
		setPropertyFromGroup('strumLineNotes', 7, 'visible', false)
	end
	
	if showOnlyStrums == true then
		doTweenAlpha('healthBarBGtween', 'healthBarBG',0,0.000114514, 'linear');
      doTweenAlpha('black', 'black',0,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',0,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',0,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',0,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',0,0.000114514, 'linear');
      doTweenAlpha('iconP2tween', 'iconP2',0,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',0,0.000114514, 'linear');
      doTweenAlpha('iconP1tween', 'iconP1',0,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',0,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',0,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',0,0.000114514, 'linear');
	  setProperty('iconP1F.visible',false)
	  setProperty('iconP2F.visible',false)
	elseif showOnlyStrums == false then
		doTweenAlpha('healthBarBGtween', 'healthBarBG',1,0.000114514, 'linear');
      doTweenAlpha('black', 'black',1,0.000114514, 'linear');
	  doTweenAlpha('gray', 'gray',1,0.000114514, 'linear');
	  doTweenAlpha('yellow', 'yellow',1,0.000114514, 'linear');
	  doTweenAlpha('usnametext', 'usnametext',1,0.000114514, 'linear');
	  doTweenAlpha('healthBartween', 'healthBar',1,0.000114514, 'linear');
	  doTweenAlpha('winningIcon', 'winningIcon',1,0.000114514, 'linear');
	  doTweenAlpha('winningIconDad', 'winningIconDad',1,0.000114514, 'linear');
      doTweenAlpha('fScoretween', 'fakeScore',1,0.000114514, 'linear');
      doTweenAlpha('Scoretween', 'NewScoreTxt',1,0.000114514, 'linear');
	  setProperty('iconP1F.visible',true)
	  setProperty('iconP2F.visible',true)
	end
	--debugPrint(getProperty('defaultCamZoom'))
end

function setCamZoom(a)
	setProperty('camGame.zoom', a)
end

function setHudZoom(a)
	setProperty('camHUD.zoom', a)
end

function setActorX(a, b)
	setPropertyFromGroup('strumLineNotes', 0, 'x', defaultOpponentStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 1, 'x', defaultOpponentStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 2, 'x', defaultOpponentStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 3, 'x', defaultOpponentStrumX3 + a)
	setPropertyFromGroup('strumLineNotes', 4, 'x', defaultPlayerStrumX0 + a)
	setPropertyFromGroup('strumLineNotes', 5, 'x', defaultPlayerStrumX1 + a)
	setPropertyFromGroup('strumLineNotes', 6, 'x', defaultPlayerStrumX2 + a)
	setPropertyFromGroup('strumLineNotes', 7, 'x', defaultPlayerStrumX3 + a)
end

function setActorY(a, b)	
	setPropertyFromGroup('strumLineNotes', 0, 'y', defaultOpponentStrumY0 + a)
	setPropertyFromGroup('strumLineNotes', 1, 'y', defaultOpponentStrumY1 + a)
	setPropertyFromGroup('strumLineNotes', 2, 'y', defaultOpponentStrumY2 + a)
	setPropertyFromGroup('strumLineNotes', 3, 'y', defaultOpponentStrumY3 + a)
	setPropertyFromGroup('strumLineNotes', 4, 'y', defaultPlayerStrumY0 + a)
	setPropertyFromGroup('strumLineNotes', 5, 'y', defaultPlayerStrumY1 + a)
	setPropertyFromGroup('strumLineNotes', 6, 'y', defaultPlayerStrumY2 + a)
	setPropertyFromGroup('strumLineNotes', 7, 'y', defaultPlayerStrumY3 + a)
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

function onCreatePost()
	addCharacterToList('taki-white', 'Dad');
	addCharacterToList('bf-demon-white', 'Bf');
	addCharacterToList('gf-white', 'Gf');
	
	makeLuaSprite('blackBGalt', nil, -750, -300)
	makeGraphic('blackBGalt', 8024, 8024, '000000')
	addLuaSprite('blackBGalt', false)
	setProperty('blackBGalt.alpha', 0.000000001)
	
	makeLuaSprite('whiteBG', nil, -1050, -300)
	makeGraphic('whiteBG', 8024, 8024, 'FFFFFF')
	addLuaSprite('whiteBG', false)
	setProperty('whiteBG.alpha', 0.000000001)
		
	makeLuaSprite('blackBG', nil, -1050, -300)
	makeGraphic('blackBG', 8024, 8024, '000000')
	addLuaSprite('blackBG', false)
	setProperty('blackBG.alpha', 0.000000001)
	
	makeLuaSprite('WTF', nil, -750, -300)
	makeGraphic('WTF', 8024, 8024, '000000')
	addLuaSprite('WTF', true)
	setProperty('WTF.alpha', 0.01)

end

function flash(idk)
	setProperty('gf.alpha', 1)
	setProperty('dad.alpha', 1)
	setProperty('bf.alpha', 1)
	doTweenAlpha('idkAlpha', 'blackBGalt', 1, 0.0000000000001)
	if idk == 'black' then
		changeColor('black')
		doTweenAlpha('dadAlpha', 'dad', 0, 0.5)
		doTweenAlpha('bfAlpha', 'boyfriend', 0, 0.5)
		doTweenAlpha('gfAlpha', 'gf', 0, 0.5)
		doTweenAlpha('BGAlpha', 'blackBG', 0, 0.5)
	end
	if idk == 'white' then
		changeColor('white')
		setProperty('dad.alpha', 1)
		setProperty('boyfriend.alpha', 1)
		setProperty('gf.alpha', 1)
		doTweenAlpha('dadAlpha', 'dad', 0, 0.5)
		doTweenAlpha('bfAlpha', 'boyfriend', 0, 0.5)
		doTweenAlpha('gfAlpha', 'gf', 0, 0.5)
		doTweenAlpha('BGAlpha', 'whiteBG', 0, 0.5)
	end
end

function changeColor(eywq)
	if eywq == 'black' then
		setProperty('blackBG.alpha', 1)
		setProperty('whiteBG.alpha', 0)
		setProperty('blackBGalt.alpha', 0)
		triggerEvent('Change Character', 'dad', 'taki-white')
		triggerEvent('Change Character', 'bf', 'bf-demon-white')
		triggerEvent('Change Character', 'gf', 'gf-white')
		doTweenColor('dadColor', 'dad', 'FFFFFF', 0.00000000000000000001)
		doTweenColor('gfColor', 'gf', 'FFFFFF', 0.000000000000001)
		doTweenColor('bfColor', 'boyfriend', 'FFFFFF', 0.00000000000000001)
		setProperty('frontEff.alpha', 0)
	end
	if eywq == 'white' then
		setProperty('whiteBG.alpha', 1)
		setProperty('blackBGalt.alpha', 0)
		setProperty('blackBG.alpha', 0)
		triggerEvent('Change Character', 'dad', 'taki-white')
		triggerEvent('Change Character', 'bf', 'bf-demon-white')
		triggerEvent('Change Character', 'gf', 'gf-white')
		setProperty('dad.color', '000000')
		setProperty('boyfriend.color', '000000')
		setProperty('gf.color', '000000')
		setProperty('frontEff.alpha', 0)
	end
	if eywq == 'normal' then
		triggerEvent('Change Character', 'dad', 'taki1')
		triggerEvent('Change Character', 'gf', 'gf1')
		triggerEvent('Change Character', 'bf', 'bf-demon')
		setProperty('whiteBG.alpha', 0)
		setProperty('blackBG.alpha', 0)
		setProperty('boyfriend.x', 1270)
		setProperty('dad.x', -300)
		setProperty('dad.y', 50)
		setProperty('gf.visible', true)
		triggerEvent('Camera Follow Pos', '', '')
		setProperty('frontEff.alpha', 0.3)
	end
	doTweenAlpha('dadAlpha', 'dad', 1, 0.000000005)
	doTweenAlpha('bfAlpha', 'boyfriend', 1, 0.000000005)
	doTweenAlpha('gfAlpha', 'gf', 1, 0.000000005)
end

function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.25 then
        setProperty('health', health- 0.015)
    end
end