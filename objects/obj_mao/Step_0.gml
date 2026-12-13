if(mouse_check_button(mb_left) && canShoot){
	var _tiro = instance_create_layer(x, y, "Instances", obj_tiro);
	var _dir = point_direction(x, y, mouse_x, mouse_y);
	
	_tiro.direction = _dir;
	_tiro.speed = 6;
	_tiro.image_angle = _dir;
	
	if (!audio_is_playing(snd_tiro)) {
		var _som = audio_play_sound(snd_tiro, 1, false);
		audio_sound_pitch(_som, random_range(0.92, 1.08));
		audio_sound_gain(_som, 0.1, 0);
	}
	
	if(global.tiro_triplo){
		var _tiro_left = instance_create_layer(x, y, "Instances", obj_tiro);
		_tiro_left.direction = _dir - 15;
		_tiro_left.speed = 6;
		_tiro_left.image_angle = _dir - 15;
		
		var _tiro_right = instance_create_layer(x, y, "Instances", obj_tiro);
		_tiro_right.direction = _dir + 15;
		_tiro_right.speed = 6;
		_tiro_right.image_angle = _dir + 15;
	}
	canShoot = false
	var atk_speed_atual = global.sobrecarga ? global.atkSpd * 1.5 : global.atkSpd;
	alarm[0] = max(1, game_get_speed(gamespeed_fps) / (3*atk_speed_atual))
} 