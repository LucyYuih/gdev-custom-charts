function onEvent(name,value1,value2)
	
	if name == 'Stage' then
                    if value1 == 'fever5pixel' then
	 setPropertyFromClass('PlayState', 'isPixelStage', true);
	 end
end
end