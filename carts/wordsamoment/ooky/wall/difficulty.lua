function setDifficulty()
	if SCORE.count <= 2 then
		GAME.difficulty = 1
	end
	if SCORE.count > 2 then
		GAME.difficulty = 2
	end
end