function transitionMainMenuToGameplayUpd()
	-- Moving main menu to the left

	menuElapsedTime = (TIMER.main_menu_transition / DURATION.main_menu_transition)
	MAIN_MENU.name_position.x = flr(MAIN_MENU.name_position.x_end + (10 - MAIN_MENU.name_position.x_end) * menuElapsedTime)
	GHOST.x = flr(64 + (GHOST.x_main_menu - 64) * menuElapsedTime)
	if TIMER.main_menu_transition == 0 then
		setActiveMode("gameplay")
	end
end

function transitionMainMenuToGameplayDrw()
	printMainMenu()
end