///@desc Flower Attack

radialAttack(3,offset)
offset += 15
if (offset < 360) {
	alarm[1] = game_get_speed(gamespeed_fps) / 15
} else {
	alarm[0] = game_get_speed(gamespeed_fps)
	offset=0
}