local allowCountdown = false
function onStartCountdown()
    if not allowCountdown and not seenCutscene then 
        startVideo('prepare');
        allowCountdown = true;
     return Function_Stop;
     end
return Function_Continue;
end
