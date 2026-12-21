function onEvent(name,value1,value2)
	
	if name == 'Stage' then
                    if value1 == 'fever5demon' then
					setProperty('yukichi.visible', true)
		setProperty('leo.visible', true)
		setProperty('worried.visible', true)
		setProperty('crowd.visible', true)
		
		setProperty('yukichiP.visible', false)
		setProperty('leoP.visible', false)
		setProperty('worriedP.visible', false)
		setProperty('crowdP.visible', false)
	 setPropertyFromClass('PlayState', 'isPixelStage', false);
                    end
end
end