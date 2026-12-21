function onCreatePost()
	setProperty('scoreTxt.visible', false)
	
	makeLuaText('NewScoreTxt', 'Score: 0 | Misses: 0 | Accurary: 0% · '..ratingFC, getPropertyFromClass('flixel.FlxG', 'width'),getProperty('scoreTxt.x'), getProperty('scoreTxt.y'))
	setTextSize('NewScoreTxt', 20)
	setObjectCamera('NewScoreTxt', 'hud')
	addLuaText('NewScoreTxt')
	setProperty('NewScoreTxt.antialiasing', true)
	
	makeLuaText('msTiming', 'ms', 0, 540, 320)
	setTextSize('msTiming', 30)
	addLuaText('msTiming')
	setTextFont('msTiming', 'fevertown.ttf')
	setObjectCamera('msTiming', 'hud')
	setProperty('msTiming.alpha', 0)
	setTextColor('msTiming', 'CC66FF')
	
	setProperty('timeBar.visible', false)
	setProperty('timeTxt.visible', false)
	setProperty('timeBarBG.visible', false)
	
	if downscroll then
        makeLuaSprite('black', nil, 350, 680)
        makeLuaSprite('gray', nil, 354, 684.25)
        makeLuaSprite('yellow', nil, 354, 684.25)

        addLuaSprite('black', true)
        addLuaSprite('gray', true)
        addLuaSprite('yellow', true)

        setObjectCamera('black', 'hud')
        setObjectCamera('gray', 'hud')
        setObjectCamera('yellow', 'hud')
        
        makeGraphic('black', 332, 330, '000000')
        makeGraphic('gray', 334, 334, '9900CC')
        makeGraphic('yellow', 334, 334, 'CC66FF')
        
        scaleObject('black', 1.73, .058)
        scaleObject('gray', 1.7, .030)
        scaleObject('yellow', 1.7, .030)
        
    else
        makeLuaSprite('black', nil, 350, 20)
        makeLuaSprite('gray', nil, 354, 24.25)
        makeLuaSprite('yellow', nil, 354, 24.25)

        addLuaSprite('black', true)
        addLuaSprite('gray', true)
        addLuaSprite('yellow', true)

        setObjectCamera('black', 'hud')
        setObjectCamera('gray', 'hud')
        setObjectCamera('yellow', 'hud')
        
        makeGraphic('black', 332, 330, '000000')
        makeGraphic('gray', 334, 334, '9900CC')
        makeGraphic('yellow', 334, 334, 'CC66FF')
        
        scaleObject('black', 1.73, .058)
        scaleObject('gray', 1.7, .030)
        scaleObject('yellow', 1.7, .030)
        
		if downscroll then
        makeLuaText('usnametext', 'Bad Nun - Foodieti', 1000, 130, 675.5)
		else
		makeLuaText('usnametext', 'Bad Nun - Foodieti', 1000, 130, 17.5)
		end
        setTextSize('usnametext', 19)
        addLuaText('usnametext')
        setTextAlignment('usnametext', 'CENTER')
    end
    
    setProperty('gray.alpha', 0.6)
end

function onUpdatePost()
	setProperty('NewScoreTxt.scale.x', getProperty('scoreTxt.scale.x'))
    setProperty('NewScoreTxt.scale.y', getProperty('scoreTxt.scale.y'))
    
    scaleObject('yellow', 1.7 * getProperty("songPercent"), .030)
    
    if curStep == 1407 then
    	setTextFont('NewScoreTxt', '123.ttf')
    end
    
    if curStep == 1793 then
    	setTextFont('NewScoreTxt', 'vcr.ttf')
    end
    
    if curStep > 1407 and curStep < 1792 then
    	local acc = rating * 100
    	if hits < 1 then
    		setTextString('NewScoreTxt', 'スコア: '..score..' | 見逃した: '..getProperty('songMisses')..' | 正確さ: '..math.floor(acc*100)/100 .. '% · (SFC)')
    	else
    		setTextString('NewScoreTxt', 'スコア: '..score..' | 見逃した: '..getProperty('songMisses')..' | 正確さ: '..math.floor(acc*100)/100 .. '% · ('..ratingFC..')')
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