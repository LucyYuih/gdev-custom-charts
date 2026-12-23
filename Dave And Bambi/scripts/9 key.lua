funnyold = false
--uncomment the lines about iconP2 for a truly immersive experience
function onUpdate()
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.NINE') then
		if funnyold == false then
		loadGraphic('iconP1', 'icons/icon-bf-old', 150, 150)
		addAnimation('iconP1', getProperty('boyfriend.curCharacter'), {0,1}, 0, false)
		setProperty('iconP1.flipX', true)
		--loadGraphic('iconP2', 'icons/icon-dad', 150, 150)
		--addAnimation('iconP2', getProperty('dad.curCharacter'), {0,1}, 0, false)
		funnyold = true
		else
		loadGraphic('iconP1', 'icons/icon-'..getProperty('boyfriend.healthIcon')) --stupid load, just for the width and height
		loadGraphic('iconP1', 'icons/icon-'..getProperty('boyfriend.healthIcon'), math.floor(getProperty('iconP1.width')/2), math.floor(getProperty('iconP1.height')))
		addAnimation('iconP1', getProperty('boyfriend.curCharacter'), {0,1}, 0, false)
		setProperty('iconP1.flipX', true)
		--loadGraphic('iconP2', 'icons/icon-'..getProperty('dad.healthIcon')) --stupid load, just for the width and height
		--loadGraphic('iconP2', 'icons/icon-'..getProperty('dad.healthIcon'), math.floor(getProperty('iconP2.width')/2), math.floor(getProperty('iconP2.height')))
		--addAnimation('iconP2', getProperty('dad.curCharacter'), {0,1}, 0, false)
		funnyold = false
		end
	end
end