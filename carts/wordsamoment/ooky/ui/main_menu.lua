function mainMenuDraw()
	mainMenuArrowOffsetUpdate()
	mainMenuPrint()
end

function mainMenuArrowOffsetUpdate()
	if TIMER.main_menu_arrow_offset_animation == 0 then
		TIMER.main_menu_arrow_offset_animation = DURATION.main_menu_arrow_offset_animation
		-- MAIN_MENU.arrow_x_offset = 1 - MAIN_MENU.arrow_x_offset
		MAIN_MENU.arrow_position.x = -MAIN_MENU.arrow_position.x + 21
	end
end

function mainMenuPrint()
	print("\^w\^t" .. "oOKY", MAIN_MENU.name_position.x, MAIN_MENU.name_position.y, COLORS.green)
	for index, option in ipairs(MAIN_MENU.options) do
		print(MAIN_MENU.menu_text_style.default .. option.label, MAIN_MENU.menu_position.x, MAIN_MENU.menu_position.y + (11 * index), COLORS.dark_purple)
		if MAIN_MENU.current_option == index then
			MAIN_MENU.arrow_position.y = MAIN_MENU.menu_position.y + (11 * index)
			print(MAIN_MENU.menu_text_style.focused .. option.label, MAIN_MENU.menu_position.x, MAIN_MENU.menu_position.y + (11 * index), COLORS.pink)
			print(chr(23), MAIN_MENU.arrow_position.x, MAIN_MENU.menu_position.y + (11 * index), COLORS.green)
		end
	end
end

-- f(x) = -x + 21

function mainMenuNavigateOptions()
	if btnp(⬇️) then
		if (MAIN_MENU.current_option + 1 > #MAIN_MENU.options) then
			MAIN_MENU.current_option = 1
		else
			MAIN_MENU.current_option += 1
		end
	end

	if btnp(⬆️) then
		if (MAIN_MENU.current_option - 1 == 0) then
			MAIN_MENU.current_option = #MAIN_MENU.options
		else
			MAIN_MENU.current_option -= 1
		end
	end

	-- print(MAIN_MENU.current_option, 80, 100, COLORS.green)
	-- end
end

function mainMenuExecuteSelectedOption()
	if btnp(5) then
		if MAIN_MENU.current_option == 1 then
			setActiveMode("main_menu_to_gameplay")
			TIMER.main_menu_transition = DURATION.main_menu_transition
		end
		-- if MAIN_MENU.current_option == "high_scores" then
		-- 	-- show high scores
		-- end
		if MAIN_MENU.current_option == 3 then
			cls(COLORS.black)
			stop()
		end
	end
end
-- Centered rects
-- w, h = 80, 50
-- rect(64 - (w / 2), 64 - (h / 2), 64 + (w / 2), 64 + (h / 2), COLORS.green)