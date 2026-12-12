function mainMenuDraw()
	mainMenuArrowOffSetUpdate()
	mainMenuPrint()
end

function mainMenuArrowOffSetUpdate()
	if TIMER.main_menu_arrow_offset_animation == 0 then
		TIMER.main_menu_arrow_offset_animation = DURATION.main_menu_arrow_offset_animation
		MAIN_MENU.arrow_x_offset = 1 - MAIN_MENU.arrow_x_offset
	end
end

function mainMenuPrint()
	local arrow_position
	print("\^w\^t" .. "oOKY", MAIN_MENU.name_position.x, MAIN_MENU.name_position.y, COLORS.pink)
	print("\n\n", MAIN_MENU.name_position.x + 8, MAIN_MENU.name_position.y, COLORS.dark_purple)

	for index, option in ipairs(MAIN_MENU.options) do
		if MAIN_MENU.current_option == index then
			arrow_position = "\*" .. index + 7 .. "\n"
			print(option.label .. "\n", COLORS.pink)
		else
			print(option.label .. "\n", COLORS.dark_purple)
		end
	end
	print(arrow_position .. chr(23), MAIN_MENU.name_position.x + MAIN_MENU.arrow_x_offset, arrow_position, COLORS.pink)
end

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