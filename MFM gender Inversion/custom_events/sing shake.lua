function opponentNoteHit(id, noteData, noteType, isSustainNote)
    characterPlayAnim('gf', 'scared', false);
    triggerEvent('Screen Shake', '0.06, 0.02', '0, 0');
end