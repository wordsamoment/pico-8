function cameraShake()
	local shake_x = rnd(CAMERA.intensity) - (CAMERA.intensity / 2)
	local shake_y = rnd(CAMERA.intensity) - (CAMERA.intensity / 2)

	camera(shake_x, shake_y)

	CAMERA.intensity *= 0.9
	if CAMERA.intensity < 0.3 then
		CAMERA.intensity = 0
	end
end