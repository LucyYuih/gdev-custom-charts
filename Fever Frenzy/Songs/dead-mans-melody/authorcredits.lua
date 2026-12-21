function onCreatePost()
		if downscroll then
		makeLuaText('usnametext', 'Dead Mans Melody - FPLester', 1000, 130, 675.5)
		else
		makeLuaText('usnametext', 'Dead Mans Melody - FPLester', 1000, 130, 17.5)
		end
        setTextSize('usnametext', 19)
        addLuaText('usnametext')
        setTextAlignment('usnametext', 'CENTER')
end