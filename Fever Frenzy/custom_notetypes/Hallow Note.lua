function onCreate()
	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Hallow Note' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'hallowNotes');
			setPropertyFromGroup('unspawnNotes', i, 'missHealth', 2);
			setPropertyFromGroup('unspawnNotes', i, 'noMissAnimation', true);
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true);
		end
	end
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
	if noteType == 'Hallow Note' then
		playAnim('boyfriend', 'dodge', true);
		setProperty('boyfriend.specialAnim', true);
	end
end