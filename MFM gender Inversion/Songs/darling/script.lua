function onCreate()

	setProperty('dad.visible',false)

	setProperty("skipCountdown", true)

	setProperty('strumLineNotes.cameras', true)
	setPropertyFromClass('ClientPrefs', 'noteSplashes', false)
	setPropertyFromClass('ClientPrefs', 'hideHud', true)
	setProperty("showComboNum", false)
	setProperty('healthBar.visible', false)
	setProperty('healthBarBG.visible', false)
	setProperty('healthicon.visible', false)
	setProperty('iconP2.visible', false)
	setProperty('iconP1.visible', false)

	close(true)
end