------ skill.lua -----------------------
---- CALCULATIONS -----------------------
function ghostInvisibleSkillUpdate()
	if TIMER.ghost_invisible_cooldown == 0 then
		if btnp(🅾️) then
			sfx(2)
			TIMER.ghost_invisible = DURATION.ghost_invisible
			GHOST.invisible = true
			TIMER.ghost_invisible_cooldown = DURATION.ghost_invisible_cooldown
		end
	end

	if TIMER.ghost_invisible == 0 then
		sfx(-2)
		GHOST.invisible = false
	end
end

---- DRAWING -----------------------
function ghostInvisibleSkillIconDraw()
	palt(COLORS.midnight, true)
	palt(COLORS.black, false)
	if MODE.game_over then
		spr(10, 2, 110, 2, 2)
	else
		if TIMER.skill_icon_animation == 0 then
			TIMER.skill_icon_animation = DURATION.skill_icon_animation
			GHOST_SKILL.icon_y_offset = 1 - GHOST_SKILL.icon_y_offset
		end

		local elapsedTime = (TIMER.ghost_invisible_cooldown / DURATION.ghost_invisible_cooldown)
		local skillHeight = 0 + (2 - 0) * elapsedTime
		-- 2 is the total height needed to draw the full icon sprite (it's 2 sprites)

		if TIMER.ghost_invisible_cooldown == 0 then
			spr(12, 2, 110 - GHOST_SKILL.icon_y_offset, 2, 2)
		else
			spr(12, 2, 110, 2, 2)
			spr(10, 2, 110, 2, skillHeight)
		end
		palt(COLORS.midnight, false)
		palt(COLORS.black, true)
	end
end