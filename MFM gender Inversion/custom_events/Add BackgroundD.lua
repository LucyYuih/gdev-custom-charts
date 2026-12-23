-- Event notes hooks
function onEvent(name, value1, value2)
	if name == 'Add BackgroundD' then
		makeLuaSprite(value1, value1, 90, 2)
		setScrollFactor(value1, value2);
		addLuaSprite(value1, false)
	end
end