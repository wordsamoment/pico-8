function transitionMainMenuToGameplayUpd()
	-- Moving main menu to the left
	local name_menu_x_diff = MAIN_MENU.menu_position.x - MAIN_MENU.name_position.x
	local menu_elapsed_time = TIMER.main_menu_transition / DURATION.main_menu_transition
	MAIN_MENU.name_position.x = flr(MAIN_MENU.name_position.x_end + (10 - MAIN_MENU.name_position.x_end) * menu_elapsed_time)
	MAIN_MENU.arrow_position.x = MAIN_MENU.name_position.x

	MAIN_MENU.menu_position.x = MAIN_MENU.name_position.x + name_menu_x_diff
	GHOST.x = flr(30 + (GHOST.x_main_menu - 30) * menu_elapsed_time)
	if TIMER.main_menu_transition == 0 then
		setActiveMode("gameplay")
	end
end

function transitionMainMenuToGameplayDrw()
	mainMenuPrint()
end