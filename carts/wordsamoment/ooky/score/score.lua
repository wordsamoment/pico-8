-- CALCULATION
function scoreIncrease()
	for wall in all(WALLS) do
		if GHOST.x == wall.x + wall.width then
			SCORE.count += 1
			sfx(3)
		end
	end
end

function scoreGetFromCart()
	SCORE.hs1 = dget(0)
	SCORE.hs2 = dget(1)
	SCORE.hs3 = dget(2)
end

function scoreSetToCart()
	if SCORE.count > dget(0) then
		dset(0, SCORE.count)
	elseif SCORE.count > dget(1) then
		dset(1, SCORE.count)
	elseif SCORE.count > dget(2) then
		dset(2, SCORE.count)
	end
end

function scoreResetHighScore()
	dset(0, 0)
	dset(1, 0)
	dset(2, 0)
end
-- DRAWING
function scoreDraw()
	PRINT:score(SCORE.count, 10, COLORS.green)
end

function scoreHighScorePanelDraw()
	local arrow_x = 16
	if TIMER.main_menu_arrow_offset_animation == 0 then
		TIMER.main_menu_arrow_offset_animation = DURATION.main_menu_arrow_offset_animation
		-- MAIN_MENU.arrow_x_offset = 1 - MAIN_MENU.arrow_x_offset
		arrow_x = -arrow_x + 31
	end

	rectfill(10, 50, 50, 90, COLORS.black)
	rect(10, 50, 50, 90, COLORS.green)
	?"1st: \0", 15, 55, COLORS.white
	?dget(0), COLORS.green
	?"2nd: \0", COLORS.white
	?dget(1), COLORS.green
	?"3rd: \0", COLORS.white
	?dget(2), COLORS.green

	print("\n" .. TEXT.style.focused .. "  back\0")
	print(chr(23), arrow_x, 79, COLORS.green)
end

function scoreBackToMainMenu()
	if btnp(❎) then
		sfx(5)
		setActiveMode("main_menu")
	end
end