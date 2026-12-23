-- Event notes hooks
function onEvent(name, value1, value2)
	if name == 'Add Background' then
		makeLuaSprite(value1, value1, 90, -50)
		setScrollFactor(value1, value2);
		addLuaSprite(value1, false)
	end
end