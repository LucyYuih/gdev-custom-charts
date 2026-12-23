
function onCreate()
    luaDebugMode = true
    runHaxeCode(
        [[
            for(unspawn in game.unspawnNotes){
                if(unspawn.strumTime >= ]]..songLength..[[){
                    game.unspawnNotes.remove(unspawn);
                }
            }
        ]]
    )
    addLoopedNotes()
end
function addLoopedNotes()
    runHaxeCode(
        [[
            var noteLoop = game.notes.copy();
            for(noteL in noteLoop){
                noteL.strumTime += ]]..songLength..[[;
                game.unspawnNotes.push(noteL);
            }
            var unspawnArray = game.unspawnNotes.copy();
            for(noteUns in unspawnArray){
                noteUns.strumTime += ]]..songLength..[[;
                game.unspawnNotes.push(noteUns);
            }
            return true;
        ]]
    )
end
function onUpdate()
    setProperty('generatedMusic',true)
    setProperty('endingSong',false)
    setProperty('inCutscene',false)
end
function onEndSong()
    --setPropertyFromClass('Conductor', 'songPosition', 0)
    --setPropertyFromClass('flixel.FlxG','sound.music.time',0)

    setPropertyFromClass('flixel.FlxG','sound.music.volume',1)
    
    runHaxeCode(
        [[
            for(note in game.notes){
                note.strumTime -= game.songLength;
            }
            for(unspawnNote in game.unspawnNotes){
                unspawnNote.strumTime -= game.songLength;
            }
        ]]
    )
    addLoopedNotes()
    setProperty('canPause',true)
   
    
    return Function_Stop;
end