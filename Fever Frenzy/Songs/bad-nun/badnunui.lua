
function onUpdatePost()
	setProperty('NewScoreTxt.scale.x', getProperty('scoreTxt.scale.x'))
    setProperty('NewScoreTxt.scale.y', getProperty('scoreTxt.scale.y'))
    
    scaleObject('yellow', 1.7 * getProperty("songPercent"), .030)
    
    if curStep == 1407 then
    	setTextFont('NewScoreTxt', '思源黑体.ttf')
    end
    
    if curStep == 1793 then
    	setTextFont('NewScoreTxt', 'vcr.ttf')
    end
    
    if curStep > 1407 and curStep < 1792 then
    	local acc = rating * 100
    	if hits < 1 then
    		setTextString('NewScoreTxt', 'スコア: '..score..' | 漏れ: '..getProperty('songMisses')..' | 精度せいど: '..math.floor(acc*100)/100 .. '% · (SFC)')
    	else
    		setTextString('NewScoreTxt', 'スコア: '..score..' | 漏れ: '..getProperty('songMisses')..' | 精度せいど: '..math.floor(acc*100)/100 .. '% · ('..ratingFC..')')
    	end
    else
    	local acc = rating * 100
    	if hits < 1 then
    		setTextString('NewScoreTxt', 'Score: '..score..' | Misses: '..getProperty('songMisses')..' | Accurary: '..math.floor(acc*100)/100 .. '% · (SFC)')
    	else
    		setTextString('NewScoreTxt', 'Score: '..score..' | Misses: '..getProperty('songMisses')..' | Accurary: '..math.floor(acc*100)/100 .. '% · ('..ratingFC..')')
    	end
    end
    
    for i = 0, getProperty('grpNoteSplashes.length')-1 do
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.x', -30)
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.y', -50)
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if not isSustainNote then
		songPosition = getPropertyFromClass('Conductor','songPosition')
		strumTime = getPropertyFromGroup('notes', id, 'strumTime')
		msTiming = string.format('%0.2f', songPosition - strumTime)
		
		setTextString('msTiming', msTiming..'ms')
		setProperty('msTiming.alpha', 1)
	end
	runTimer('LOLIDK', 1, 1)
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'LOLIDK' then
        doTweenAlpha('LOLIDK', 'msTiming', 0, 0.5)
    end
end