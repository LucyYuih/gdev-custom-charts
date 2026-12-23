function onCreate()
    if curStage == 'VoiidBoxingRingFar' then
        makeLuaSprite('Ring2', 'VoiidBoxingRingFar/Ring2',getProperty('Ring.x'),getProperty('Ring.y'))
        scaleObject('Ring2',2,2)
        setProperty('Ring2.alpha',0.001)

        makeLuaSprite('Ring3', 'VoiidBoxingRingFar/Ring3',getProperty('Ring.x'),getProperty('Ring.y'))
        scaleObject('Ring3',2,2)
        setProperty('Ring3.alpha',0.001)

        addLuaSprite('Ring2',false)
        addLuaSprite('Ring3',false)
        setObjectOrder('Ring2', getObjectOrder('Ring'))
        setObjectOrder('Ring3', getObjectOrder('Ring'))
    end
end
function onBeatHit()
    if curStage == 'VoiidBoxingRingFar' then
        --[[
        if getProperty('', 'altAnim') ~= lastAltAnim then

            setCharacterShouldDance('dad', false)
            if getProperty('', 'altAnim') then
                playCharacterAnimation('dad', 'trans', true)
            else 
                playCharacterAnimation('dad', 'destrans', true)
            end


            lastAltAnim = getProperty('', 'altAnim')
        end
        ]]--

        if curBeat == 360 or curBeat == 1000 then
            setProperty('dad.idleSuffix','-alt')
            characterPlayAnim('dad', 'trans', true)
            setProperty('dad.specialAnim', true)
            setProperty('defaultCamZoom', 1.1)
            setProperty('dad.danceEveryNumBeats',-1)
        elseif curBeat == 368 or curBeat == 1008 then
            --setCharacterShouldDance('dad', true)
            setProperty('defaultCamZoom', 0.5)

        elseif curBeat == 364 or curBeat == 1004 then
            --triggerEvent('camera flash', 0.01, stepCrochet/100)
            cameraFlash('game', '#B700ff', stepCrochet/100)
            triggerEvent('Screen Shake', ((stepCrochet/1000)*8)..',0.02', '0,0')
            if luaSpriteExists('Ring') then
                removeLuaSprite('Ring',true)
            end
            if curBeat == 364 then
                setProperty('Ring2.alpha',1)
                --setActorVisible(false, 'undefinedSprite6') --the ring, leather engine weird ig
            elseif curBeat == 1004 then
                removeLuaSprite('Ring2',true)
                --triggerEvent('change stage', 'VoiidBoxingRing3')
                setProperty('Ring3.alpha',1)
            end
        elseif curBeat == 400 then
            setProperty('dad.idleSuffix','')
            characterPlayAnim('dad', 'destrans', true)
            setProperty('dad.danceEveryNumBeats',2)
        end
    end
end