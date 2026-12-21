function onCreatePost()
	--Iterate over all notes
	for i = 0, getProperty('unspawnNotes.length')-1 do
		--Check if the note is a Bullet Note
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Invisible' then
		setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true);
		  if songName == 'Gears' then
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'Invisible_FUCKINGDIED');
			setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0.6);
			else
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'Invisible');
			setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0.4);
          end
			setPropertyFromGroup('unspawnNotes', i, 'multSpeed', 1); --Change note speed (holy shit 0.6 is good)
			 --Change amount of health to take when you miss like a fucking moron
		end
	end
	--debugPrint('Script started!')
end