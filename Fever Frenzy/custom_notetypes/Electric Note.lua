function onCreate()
	--Iterate over all notes
	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is the note it is
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Electric Note' then
		triggerEvent('Play Animation', 'Attack', 'Dad')
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'mechanics/ELECTRICNOTE_assets'); --Change texture
			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
			
			end
		end
	end
	--debugPrint('Script started!')
end

-- Function called when you hit a note (after note hit calculations)
-- id: The note member id, you can get whatever variable you want from this note, example: "getPropertyFromGroup('notes', id, 'strumTime')"
-- noteData: 0 = Left, 1 = Down, 2 = Up, 3 = Right
-- noteType: The note type string/tag
-- isSustainNote: If it's a hold note, can be either true or false


function goodNoteHit(id, direction, noteType, isSustainNote)
    if noteType == "Electric Note" then
	health = getProperty('health')
        	setProperty('health', health- 0.3);
			characterPlayAnim('boyfriend', 'dodge', true);
			playSound('electric', 0.9);
		    triggerEvent('Play Animation', 'Attack', 'Dad')

	end
end

function noteMiss(id, noteData, noteType, isSustainNote)
	if noteType == 'Electric Note' then
	characterPlayAnim('boyfriend', 'dodge', true);
			characterPlayAnim('dad', 'Attack', true);
			triggerEvent('Play Animation', 'Attack', 'Dad')
			end
end