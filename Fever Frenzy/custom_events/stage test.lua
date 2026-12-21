function onEvent(name, value1, value2)
	if name == 'stage test' then
	removeLuaScript('stages/fever5demon')
	 if value1 == 'fever5demon' then
addLuaScript('stages/fever5demon')
loadScript('fever5demon', true)
removeLuaScript('stages/fever5pixel')
setProperty('yukichi-pixel.visivle', false);
      end
	  if value1 == 'fever5pixel' then
addLuaScript('stages/fever5pixel')
loadScript('fever5dpixel', true)
removeLuaScript('stages/fever5demon')
setProperty('yukichi.visivle', false);
      end
	end
	end