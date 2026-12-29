------ ghost.lua -----------------------
---- CALCULATIONS -----------------------
-- https://nerdyteachers.com/PICO-8/Collision/101
function ghostWorldBoundaryCollision()
	-- middle number between ceiling, ghost's y and floor (minus the ghost's srite height )
	GHOST.y = mid(WORLD.ceiling, GHOST.y, WORLD.floor - (GHOST.size - 1))
end

function ghostIsTouchingFloor()
	return GHOST.y == WORLD.floor - (GHOST.size - 1)
end

function ghostIsWallColliding(wall)
	if not GHOST.invisible then
		if GHOST.x < wall.x + wall.width
				and GHOST.x + GHOST.size > wall.x
				and GHOST.y < wall.top_part.y + wall.top_part.height - 1
				and GHOST.y + GHOST.size > wall.top_part.y then
			return true
		elseif GHOST.x < wall.x + wall.width
				and GHOST.x + GHOST.size > wall.x
				and GHOST.y < wall.bottom_part.y + wall.bottom_part.height
				and GHOST.y + GHOST.size > wall.bottom_part.y then
			return true
		else
			return false
		end
	else
		return false
	end
end

function ghostFalling()
	-- if not ghostIsTouchingFloor() then
	GHOST.y = GHOST.y - (GHOST.vertical_speed * DELTATIME)
	GHOST.vertical_speed = GHOST.vertical_speed + ((-300 * GAME.speed) * DELTATIME)
	-- end
end

function ghostJump()
	if btnp(❎) then
		GHOST.vertical_speed = GHOST.jump_speed
		GHOST.jumping = true
		TIMER.ghost_jumping = DURATION.ghost_jumping
		sfx(0)
	end

	if TIMER.ghost_jumping == 0 then
		GHOST.jumping = false
	end
end

function ghostGetCurrentColor(ghost_x, ghost_y)
	return pget(ghost_x + 2, ghost_y + 2)
end

function ghostUpdateSprite()
	local sprite_offset = 0

	if TIMER.ghost_time_between_sprites == 0 then
		TIMER.ghost_time_between_sprites = DURATION.ghost_time_between_sprites
		GHOST.sprite_choice = 1 - GHOST.sprite_choice
		-- This always flips between 1 and 0
		-- sprite_choice = 1 - 1 = 0
		-- sprite_choice = 1 - 0 = 1
	end

	if GHOST.jumping then
		sprite_offset += GHOST.next_sprite_set_step
	end

	if GHOST.invisible then
		sprite_offset += GHOST.next_sprite_set_step * 2
	end

	GHOST.current_sprite = GHOST.sprite_choice + sprite_offset
	-- Rewrite with sset, no multiple sprites of the ghost.
end

function ghostMainMenuAnimation()
	local elapsedTime = TIMER.ghost_main_menu_bob / DURATION.ghost_main_menu_bob
	GHOST.y = sin(elapsedTime) * 4 + 50
	resetTimer("ghost_main_menu_bob")
end

function ghostCalculateBehavior()
	ghostJump()
	ghostInvisibleSkillUpdate()
	ghostFalling()
	ghostWorldBoundaryCollision()
end

---- DRAWING -----------------------
function ghostDeath()
	sfx(1)
	GHOST.current_sprite = 8
end

function ghostDraw(x, y)
	spr(GHOST.current_sprite, flr(x + 0.5), flr(y + 0.5))
	ghostParticlesDraw(flr(x + 0.5), flr(y + 0.5))
end

function ghostDrawHitBox()
	rect(GHOST.x, GHOST.y, GHOST.x + GHOST.size, GHOST.y + GHOST.size, COLORS.green)
end