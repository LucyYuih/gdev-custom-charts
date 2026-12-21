function onCreatePost()
        if upscroll then
        makeLuaText('usnametext', 'Erm - Foodieti', 1000, 130, 17.5)
		end
		if downscroll then
		makeLuaText('usnametext', 'Erm - Foodieti', 1000, 130, 675.5)
		end
        setTextSize('usnametext', 19)
        addLuaText('usnametext')
        setTextAlignment('usnametext', 'CENTER')
end