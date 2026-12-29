WAM = {
	TIMER = setmetatable({}, { __index = function() return 0 end }),
	DURATION = {
		rampup_interval = 0.6,
		scramble_interval = 0.07,
		reveal_interval = 0.175,
		logo = 1.15
	},
	RANDOM_LETTERS = "abcdefghijklmnopqrstuvwxyz",
	POSITION = { x = 128 / 2 - 14 / 2, y = 56 },

	LOGO_NAME = "wordsamoment",
	FINISHED = false,
	LINGER = false


	-- handled by WAM:init
	-- LOOP = -1,
	-- CELLS = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 }
	-- LOGO_LETTERS_START = {},
	-- LOGO_LETTERS_END = {}
}

function WAM:init()
	self.LOOP = -1
	self.CELLS = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 }
	self.LOGO_LETTERS_START = {}
	self.LOGO_LETTERS_END = {}
	self.TIMER.rampup_interval = self.DURATION.rampup_interval
	self:setLogoLettersStart()
end

function WAM:setLogoLettersStart()
	for index, value in ipairs(split(self.LOGO_NAME, "")) do
		add(self.LOGO_LETTERS_START, { x = self.POSITION.x + ((index - 1) % 4) * 4, y = self.POSITION.y + ((index - 1) \ 4) * 6, letter = value })
	end
end

function WAM:renderLogoAnimation()
	if self.LOOP == -1 then
		if self.TIMER.rampup_interval == 0 then
			self.LOOP += 1
		end
		self:drawAnimation(6)
	elseif self.LOOP < 12 then
		if self.TIMER.reveal_interval == 0 then
			local random_cell = rnd(self.CELLS)
			add(self.LOGO_LETTERS_END, { x = self.LOGO_LETTERS_START[random_cell].x, y = self.LOGO_LETTERS_START[random_cell].y, letter = self.LOGO_LETTERS_START[random_cell].letter })
			del(self.CELLS, random_cell)
			self.TIMER.reveal_interval = self.DURATION.reveal_interval
			self.LOOP += 1
		end
		self:drawAnimation(6)
	elseif self.LOOP == 12 then
		self:drawAnimation(7)
	end

	if self.LINGER == false and self.LOOP == 12 then
		self.TIMER.logo = self.DURATION.logo
		self.LINGER = true
	end
end

function WAM:drawAnimation(logo_letter_color)
	if self.TIMER.scramble_interval == 0 then
		cls(0)
		local x = self.POSITION.x

		-- Print Random letters
		for i = 0, 3, 1 do
			x = print(rnd(split(self.RANDOM_LETTERS, "")), x, self.POSITION.y, 5)
			?rnd(split(self.RANDOM_LETTERS, ""))
			?rnd(split(self.RANDOM_LETTERS, ""))
		end

		-- Print Logo Letters
		for cell in all(self.LOGO_LETTERS_END) do
			rectfill(cell.x, cell.y, cell.x + 3, cell.y + 4, 0)
			?cell.letter, cell.x, cell.y, logo_letter_color
		end

		self.TIMER.scramble_interval = self.DURATION.scramble_interval
	end
end

function WAM:isFinished()
	if self.TIMER.logo == 0 and self.LINGER == true then
		self.FINISHED = true
	end
	return self.FINISHED
end