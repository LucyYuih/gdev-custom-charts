function onCreatePost()
	 setProperty('scoreTxt.visible', false)
	 setProperty('timeTxt.visible', false)
	 setProperty('timeBar.visible', false)

	 makeLuaText('vanillaScore', 'Score: 0',0,-2000,0)
	 setTextAlignment('vanillaScore', 'right')
	 setProperty('vanillaScore.y', getProperty('scoreTxt.y') +15)
	 setProperty('vanillaScore.x', 425)
	 addLuaText('vanillaScore', true)

setPropertyFromClass('lime.app.Application', 'current.window.title', "Friday Night Funkin' | VS. Dave and Bambi V2.5")
setTextString('vanillaScore', 
'Score: ' .. getProperty('songScore') .. 
' | Combo breaks: ' .. getProperty('songMisses') .. 
' | Accuracy: ' .. (math.floor(getProperty('ratingPercent') * 10000) / 100) .. '% | (' .. ratingFC .. ') ' .. ratingName)
end
function onUpdatePost()
	 setHealthBarColors('FF0000', '5DED2A')

end
function onRecalculateRating()
	setTextString('vanillaScore', 
	'Score: ' .. getProperty('songScore') .. 
	' | Combo breaks: ' .. getProperty('songMisses') .. 
	' | Accuracy: ' .. (math.floor(getProperty('ratingPercent') * 10000) / 100) .. '% | (' .. ratingFC .. ') ' .. ratingName)

end
function noteMiss(membersIndex, noteData, noteType, isSustainNote)
    local random = math.random (3)
    if random == 1 then
        playSound("missnote1", 0.4, "miss1")
    elseif random == 2 then
        playSound("missnote2", 0.4, "miss2")
    elseif random == 3 then
        playSound("missnote3", 0.4, "miss3")
    end
end
