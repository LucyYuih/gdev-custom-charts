function onCreatePost()
    if not middleScroll then
        setPropertyFromGroup('opponentStrums', 0, 'x', -5000);
        setPropertyFromGroup('opponentStrums', 1, 'x', -5000);
        setPropertyFromGroup('opponentStrums', 2, 'x', -5000);
        setPropertyFromGroup('opponentStrums', 3, 'x', -5000);
 
        setPropertyFromGroup('playerStrums', 0, 'x', defaultPlayerStrumX0 - 500);
        setPropertyFromGroup('playerStrums', 1, 'x', defaultPlayerStrumX1 - 500);
        setPropertyFromGroup('playerStrums', 2, 'x', defaultPlayerStrumX2 - 90);
        setPropertyFromGroup('playerStrums', 3, 'x', defaultPlayerStrumX3 - 90);
	end
end