function globalVariablesCreate()
	pal(0)

	MODE = {
		studio_logo = false,
		main_menu = false,
		main_menu_to_gameplay = false,
		high_score = false,
		gameplay = false,
		game_over = false
	}

	DURATION = {
		main_menu_transition = 1.2,
		main_menu_arrow_offset_animation = 0.5,
		ghost_main_menu_bob = 2,
		ghost_time_between_sprites = 0.3,
		ghost_jumping = 0.2,
		ghost_invisible = 2,
		ghost_invisible_cooldown = 10,
		ghost_particle_spawn_time = 1,
		ghost_particle_move_time = 0.5,
		skill_icon_animation = 0.5,
		star_spawn_time = 1,
		star_color_time = 1,
		star_radius_time = 0.5
	}

	MAIN_MENU = {
		name_position = { x = 10, y = 30, x_end = -60 },
		menu_position = { x = 18, y = 40 },
		arrow_position = { x = 10, y },
		current_option = 1,
		options = {
			{ label = "new game", select_arrow_y = 48 },
			{ label = "high scores", select_arrow_y = 60 },
			{ label = "quit", select_arrow_y = 72 }
		}
	}

	GAME = {
		speed = 1,
		wall_gap = 32,
		max_walls = 2,
		over = false,
		sprite_size = 7,
		difficulty = 1
	}

	WORLD = {
		edge_left = 0,
		edge_right = 127,
		ceiling = 0,
		floor = 127,
		max_stars = 3,
		star_palette = { COLORS.lemon, COLORS.indigo, COLORS.plum }
	}

	MOON = {
		outer_shadow = { center_x = 117, center_y = 10, radius = 16, start_radius = 16, end_radius = 22, duration = 8, elapsed_time = 0 },
		inner_shadow = { center_x = 117, center_y = 10, radius = 15, start_radius = 18, end_radius = 20, duration = 9, elapsed_time = 0 },
		crater = { duration = 2 }
	}

	STARS = {}
	CLOUDS = {}
	WALLS = {}

	GHOST = {
		x = 30,
		y = 50,
		x_main_menu = 90,
		size = 8,
		vertical_speed = 0,
		jump_speed = GAME.speed * 90,
		current_sprite = 0,
		-- current_color,
		next_sprite_set_step = 2,
		sprite_choice = 0,
		jumping = false,
		invisible = false
	}
	GHOST_PARTICLES = {}
	GHOST_SKILL = { icon_y_offset = 0, circle_cooldown = { center_x = 10, center_y = 117, radius = 8, color = COLORS.white, points = {} } }

	SCORE = { count = 0 }
	-- and hs1,hs2,hs3 from cartdata

	MUSIC = { stopped = true, fade = 2500, SONGS = { main_menu = 0 } }

	CAMERA = {
		intensity = 1
	}

	-- Reset all TIMERS to 0.
	for name, time in pairs(TIMER) do
		TIMER[name] = 0
	end
end

function gameInit()
	globalVariablesCreate()
	scoreGetFromCart()
	setActiveMode("studio_logo")
	generateWall()

	environmentInit()
end

function isGameOver()
	-- Ghost touched the floor
	if ghostIsTouchingFloor() then
		ghostDeath()
		sfx(-2)
		return true
	end

	-- Ghost hit a wall
	for wall in all(WALLS) do
		if ghostIsWallColliding(wall) then
			ghostDeath()
			sfx(-2)
			return true
		end
	end

	-- Ghost still alive
	return false
end