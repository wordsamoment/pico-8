pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
poke(0x5f2d, 1)
-- GAME START -----------------------
DELTATIME = nil -- global delta time
-- maybe have dedicated TIMER tables later.
TIMER = setmetatable({}, { __index = function() return 0 end }) -- Clever countdown timer helper - https://lynn.github.io/blog/pico-timers/

DURATION = {
	letter_flip = 0.075,
	letter_flip_animation = 0.15
}

function calculateDeltaTime()
	if (DELTATIME == nil) then
		DELTATIME = 1 / stat(8)
		-- stat(8) = Target FPS in PICO8
	end
end

function calculateTimers()
	for name, time in pairs(TIMER) do
		TIMER[name] = max(0, time - DELTATIME)
		-- minus DELTATIME let's you write seconds as 1 not as 60
		-- added "- DELTATIME" compared to lynn's to achieve this.
	end
end

function _init()
	for name, time in pairs(TIMER) do
		TIMER[name] = 0
	end
	LOOP = 0
	NAME = "wordsamoment"
	RANDOM_LETTERS = {}
	POSITION = { x = (128 / 2) - 14 / 2, y = 56 }
end

function _update60()
	calculateDeltaTime()
	calculateTimers()
end

function _draw()
	if LOOP < 12 then
		drawAnimation(LOOP)
		if TIMER.letter_flip_animation == 0 then
			LOOP += 1
			TIMER.letter_flip_animation = DURATION.letter_flip_animation
		end
	else
		printLogo()
	end
end

function drawAnimation(loop)
	if TIMER.letter_flip == 0 then
		cls(0)

		printRandomWords()
		-- name
		-- rectfill(POSITION.x, POSITION.y, POSITION.x + (loop * 4) - 1, POSITION.y + 4, 8)

		temp_x, temp_y = print(sub(NAME, 0, min(loop, 4)), POSITION.x, POSITION.y, 0)
		rectfill(POSITION.x - 1, POSITION.y, temp_x - 1, temp_y - 2, 0)
		print(sub(NAME, 0, min(loop, 4)), POSITION.x, POSITION.y, 7)

		temp_x2, temp_y2 = print(sub(NAME, 5, min(loop, 8)), POSITION.x, POSITION.y + 6, 0)
		rectfill(POSITION.x - 1, POSITION.y + 6, temp_x2 - 1, temp_y2 - 2, 0)
		print(sub(NAME, 5, min(loop, 8)), POSITION.x, POSITION.y + 6, 7)

		temp_x3, temp_y3 = print(sub(NAME, 9, min(loop, 12)), POSITION.x, POSITION.y + 12, 0)

		rectfill(POSITION.x - 1, POSITION.y + 12, temp_x3 - 1, temp_y3 - 2, 0)
		print(sub(NAME, 9, min(loop, 12)), POSITION.x, POSITION.y + 12, 7)

		TIMER.letter_flip = DURATION.letter_flip
		RANDOM_LETTERS = {}
	end
end

function printRandomWords()
	for x = 0, 11, 1 do
		add(RANDOM_LETTERS, flr(rnd(25) + 97))
	end

	local random_string = chr(RANDOM_LETTERS[1], RANDOM_LETTERS[2], RANDOM_LETTERS[3], RANDOM_LETTERS[4], RANDOM_LETTERS[5], RANDOM_LETTERS[6], RANDOM_LETTERS[7], RANDOM_LETTERS[8], RANDOM_LETTERS[9], RANDOM_LETTERS[10], RANDOM_LETTERS[11], RANDOM_LETTERS[12])

	print(sub(random_string, 1, 4), POSITION.x, POSITION.y, 6)
	print(sub(random_string, 5, 8), POSITION.x, POSITION.y + 6, 6)
	print(sub(random_string, 9, 12), POSITION.x, POSITION.y + 12, 6)
end

function printLogo()
	cls(0)

	print("word", (128 / 2) - 14 / 2, 56, 7)
	-- local x = print("word")
	?"samo"
	?"ment"
end

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
