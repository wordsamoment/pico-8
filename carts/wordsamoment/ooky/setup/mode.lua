function setActiveMode(mode)
	for mode in pairs(MODE) do
		MODE[mode] = false
	end
	MODE[mode] = true
end

-- Studio Logo mode
function studioLogoModeUpd()
	if WAM:isFinished() then setActiveMode("main_menu") end
	if btnp(🅾️) or btnp(❎) then setActiveMode("main_menu") end
end

function studioLogoModeDrw()
	WAM:renderLogoAnimation()
end

-- Main Menu mode
function mainMenuModeUpd()
	startMusic(0)
	mainMenuNavigateOptions()
	mainMenuExecuteSelectedOption()
	ghostUpdateSprite()
	ghostMainMenuAnimation()
	ghostParticlesSpawn(GHOST.x_main_menu, GHOST.y)
	ghostParticlesMove()
	environmentUpdate()
end

function mainMenuModeDrw()
	mainSceneDraw()

	mainMenuDraw()
	ghostDraw(GHOST.x_main_menu, GHOST.y)
end

-- High Score mode
function highScoreModeUpd()
	ghostUpdateSprite()
	ghostMainMenuAnimation()
	ghostParticlesSpawn(GHOST.x_main_menu)
	ghostParticlesMove()
	scoreBackToMainMenu()
	environmentUpdate()
end

function highScoreModeDrw()
	mainSceneDraw()

	mainMenuPrintGameName()
	scoreHighScorePanelDraw()
	ghostDraw(GHOST.x_main_menu, GHOST.y)
end

-- Main Menu transition to Gameplay mode
function mainMenuTransitionToGameplayModeUpd()
	stopMusic()
	transitionMainMenuToGameplayUpd()
	ghostUpdateSprite()
	ghostMainMenuAnimation()
	ghostParticlesMove()
	environmentUpdate()
end

function mainMenuTransitionToGameplayModeDrw()
	mainSceneDraw()

	ghostDraw(GHOST.x, GHOST.y)
	transitionMainMenuToGameplayDrw()
end

-- Gameplay mode
function gameplayModeUpd()
	environmentUpdate()
	ghostParticlesSpawn(GHOST.x)
	ghostParticlesMove()
	ghostCalculateBehavior()
	ghostUpdateSprite()
	wallCalculateBehavior()
	scoreIncrease()
	setDifficulty()
	if isGameOver() then
		-- pal({ [0] = 1, -3, 4, 7, -8, 9, 2, 14, -7, -10, 8, 4, 5, 15, 14, -15 }, 1)
		-- setActiveMode("game_over")
	end
end

function gameplayModeDrw()
	mainSceneDraw()
	wallDraw()
	ghostDraw(GHOST.x, GHOST.y)
	scoreDraw()
	ghostInvisibleSkillIconDraw()
end

-- Gameover mode
function gameOverModeUpd()
	cameraShake()
	if btnp(❎) then
		-- pal({ [0] = 0, -5, 2, 3, -11, 5, 6, 7, -14, -3, -13, 11, -16, 13, 14, -15 }, 1)
		scoreSetToCart()
		gameInit()
		setActiveMode("gameplay") -- kinda mid cause gameInit sets it to main menu?
	end
	if btnp(🅾️) then
		scoreSetToCart()
		gameInit()
		setActiveMode("main_menu")
	end
end

function gameOverModeDrw()
	mainSceneDraw()
	wallDraw()
	ghostDraw(GHOST.x, GHOST.y)
	scoreDraw()
	ghostInvisibleSkillIconDraw()
	PRINT:inCenter("game over", 60, "big")
	PRINT:inCenter(TEXT.style.default .. "❎/x:retry", 80)
	PRINT:inCenter(TEXT.style.default .. "🅾️/z:main menu", 90)
end