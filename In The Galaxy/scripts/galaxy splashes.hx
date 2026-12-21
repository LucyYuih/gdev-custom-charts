function onUpdatePost(elapsed)
{
	for (sp in game.grpNoteSplashes.members)
	{
		if (sp == null || !sp.alive || sp.babyArrow == null) continue;
		var s = sp.babyArrow;
		sp.visible = s.visible && s.alpha >= 0.05;
	}
}
