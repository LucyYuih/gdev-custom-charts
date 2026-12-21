function onCreate()
	for i = 0, getProperty('opponentStrums.length')-1 do
        setPropertyFromGroup('opponentStrums', i, 'texture', 'notes/ROBO-NOTE_assets');
            if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'notes/ROBO-NOTE_assets');
            end
        end
    end