function onCreatePost()
    makeLuaText("Port", "Port By WinterND", 500, 30, 50)
    setTextAlignment("Port", "right")
    scaleObject('Port',1, 1)
    setProperty('Port.alpha', 0.75)
    setTextFont('Port', 'ND.ttf');       
    setProperty('Port.x', 775)
    setProperty('Port.y', 2)
    addLuaText("Port")
end