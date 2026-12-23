function onCreate()
    for i = 0,getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'REJECTED_NOTES' then
			setPropertyFromGroup('unspawnNotes',i,'hitHealth',-2)
			setPropertyFromGroup('unspawnNotes',i,'missHealth',0)
			setPropertyFromGroup('unspawnNotes',i,'ignoreNote',true)
			setPropertyFromGroup('unspawnNotes',i,'lowPriority',true)
			setPropertyFromGroup('unspawnNotes',i,'texture','WiiNotes/REJECTED_NOTES')
			if not getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then
				setPropertyFromGroup('unspawnNotes',i,'offset.y',200)
				setPropertyFromGroup('unspawnNotes',i,'offset.x',46)
			end
			setPropertyFromGroup('unspawnNotes',i,'rgbShader.enabled',false)
			setPropertyFromGroup('unspawnNotes',i,'noteSplashData.disabled',true)
			--updateHitboxFromGroup('unspawnNotes',i)
		end
    end
end