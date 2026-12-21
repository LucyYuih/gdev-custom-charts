function opponentNoteHit(id, noteData, noteType, isSustainNote)
	--if noteType == 'Duet wit Opponent' then
		if noteData == 0 then
			characterPlayAnim('gf','singLEFT', true)
		end
		if noteData == 1 then
			characterPlayAnim('gf','singDOWN', true)
		end
		if noteData == 2 then
			characterPlayAnim('gf','singUP', true)
		end
		if noteData == 3 then
			characterPlayAnim('gf','singRIGHT', true)
		end
	--end
end