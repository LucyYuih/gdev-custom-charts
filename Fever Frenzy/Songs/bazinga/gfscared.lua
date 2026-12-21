-- Function called when you hit a note (after note hit calculations)
-- id: The note member id, you can get whatever variable you want from this note, example: "getPropertyFromGroup('notes', id, 'strumTime')"
-- noteData: 0 = Left, 1 = Down, 2 = Up, 3 = Right
-- noteType: The note type string/tag
-- isSustainNote: If it's a hold note, can be either true or false
function opponentNoteHit(id, noteData, noteType, isSustainNote)
	if noteData == 0 then
		characterPlayAnim('gf','scared', true)
	end
	if noteData == 1 then
		characterPlayAnim('gf','scared', true)
	end
	if noteData == 2 then
		characterPlayAnim('gf','scared', true)
	end
	if noteData == 3 then
		characterPlayAnim('gf','scared', true)
	end
end