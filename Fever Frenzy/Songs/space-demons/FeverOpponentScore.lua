local enscore = 0

local settings = {
    ForeverStyleScoreText = false,
    KadeScoreText = false,
    CustomScoreText = true
}
function onCreatePost()
    local dadColR = getProperty('dad.healthColorArray[0]')
    local dadColG = getProperty('dad.healthColorArray[1]')
    local dadColB = getProperty('dad.healthColorArray[2]')
    local dadColFinal = string.format('%02x%02x%02x', dadColR, dadColG, dadColB)

    makeLuaText('EnemyScore', 'Score: 0 | Misses: 0 | Rating: ?', getTextWidth('scoreTxt'), 30, 570)
    if (settings.ForeverStyleScoreText) then
        makeLuaText('EnemyScore', 'Score: 0 • Accuracy: 0% • Misses: 0 • Rating: ?', getTextWidth('scoreTxt'), 30, 570)
    end
    if (settings.KadeScoreText) then
        makeLuaText('EnemyScore', 'Score: 0 | Combo Breaks: 0 | Accuracy: 0% | N/A', getTextWidth('scoreTxt'), 30, 570)
    end
    if (settings.CustomScoreText) then
        makeLuaText('EnemyScore', 'Score: 0 | Misses: 0 | Accuracy: 0% (SFC)', getTextWidth('scoreTxt'), 30, 570)
    end
    setObjectCamera('EnemyScore', 'hud')
    setTextAlignment('EnemyScore', 'center')
    setTextSize('EnemyScore', 15)
    setTextWidth('EnemyScore', getTextWidth('scoreTxt'))
    addLuaText('EnemyScore')
    setProperty('EnemyScore.color', getColorFromHex(dadColFinal))
    setObjectOrder('EnemyScore', getObjectOrder('scoreTxt'))
    setTextFont('EnemyScore', 'pixel.otf')
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if ('clientPrefs.scoreZoom') then
        if not isSustainNote then
            enscore = enscore + 350
            if (settings.ForeverStyleScoreText) then
                setTextString('EnemyScore', 'Score: '..enscore.. ' • Accuracy: 100.00% [SFC] • Misses: 0 • Rating: Perfect!!')
                setProperty('EnemyScore.scale.x', 1.072)
                setProperty('EnemyScore.scale.y', 1.072)
                doTweenX('BackToNormScoreEnemyX', 'EnemyScore.scale', 1, 0.2)
                doTweenY('BackToNormScoreEnemyY', 'EnemyScore.scale', 1, 0.2)
            else
            if (settings.KadeScoreText) then
                setTextString('EnemyScore', 'Score: '..enscore.. ' | Combo Breaks: 0 | Accuracy: 100.00% | (MFC) AAA')
                setProperty('EnemyScore.scale.x', 1.072)
                setProperty('EnemyScore.scale.y', 1.072)
                doTweenX('BackToNormScoreEnemyX', 'EnemyScore.scale', 1, 0.2)
                doTweenY('BackToNormScoreEnemyY', 'EnemyScore.scale', 1, 0.2)
            else
            if (settings.CustomScoreText) then
                setTextString('EnemyScore', 'Score: '..enscore..' | Misses: 0 | Accuracy: 100% • (SFC)')
                setProperty('EnemyScore.scale.x', 1.072)
                setProperty('EnemyScore.scale.y', 1.072)
                doTweenX('BackToNormScoreEnemyX', 'EnemyScore.scale', 1, 0.2)
                doTweenY('BackToNormScoreEnemyY', 'EnemyScore.scale', 1, 0.2)
        end
    end
end
end
end
end
function onEvent(name, value1, value2)
    if name == 'Change Character' then
        local dadColR = getProperty('dad.healthColorArray[0]')
        local dadColG = getProperty('dad.healthColorArray[1]')
        local dadColB = getProperty('dad.healthColorArray[2]')
        local dadColFinal = string.format('%02x%02x%02x', dadColR, dadColG, dadColB)
    
        setProperty('EnemyScore.color', getColorFromHex(dadColFinal))
    end
end

--I forgot to remove the "if the opponent is" code for this before I sent it to Rab fuck my life--