function onCreatePost()
	initSaveData('Costumes', 'psychenginemods')
	
	if getDataFromSave('Costumes', 'Custom') == true then
		triggerEvent('Change Character', 'bf', getDataFromSave('Costumes', 'skin'))
	end
end