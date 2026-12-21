function goodNoteHit(id, noteData, noteType, isSustainNote)
    if not isSustainNote then
        runHaxeCode([[
            var strum = game.playerStrums.members[]]..noteData..[[];
            game.spawnNoteSplash(strum.x + 45, strum.y + 50, ]]..noteData..[[, ]]..id..[[);
        ]])
    end
end

function opponentNoteHit(id, noteData, noteType, isSustainNote)
    if not isSustainNote then
        runHaxeCode([[
            var strum = game.opponentStrums.members[]]..noteData..[[];
            game.spawnNoteSplash(strum.x + 45, strum.y + 50, ]]..noteData..[[, ]]..id..[[);
        ]])
    end
end