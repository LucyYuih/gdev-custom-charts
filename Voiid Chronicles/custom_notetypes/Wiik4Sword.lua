
function onCreate()
    for i = 0,getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes',i,'noteType') == 'Wiik4Sword' then
			setPropertyFromGroup('unspawnNotes',i,'texture','WiiNotes/Wiik4Sword')
			setPropertyFromGroup('unspawnNotes',i,'hitHealth',0)
			setPropertyFromGroup('unspawnNotes',i,'missHealth',2)
			setPropertyFromGroup('unspawnNotes',i,'rgbShader.enabled',false)
		end
    end
end
function goodNoteHit(id, data, noteType, sus) --the	
	if noteType == 'Wiik4Sword' then
		callScript('scripts/global_functions','playerDodge',{false,data})
	end
end