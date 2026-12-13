// Inherit the parent event
event_inherited();
var _dist = point_distance(x, y, obj_player.x, obj_player.y);
if (ram_attack) {
	x += lengthdir_x(6,ram_target)
	y += lengthdir_y(6,ram_target)
}
else {
	if(_dist < 250){
		if (can_shoot) {
			var attack = irandom_range(1,2)
			show_debug_message($"Attack: {attack}")
			switch (attack) {
			    case 1:
			        alarm[1] = game_get_speed(gamespeed_fps) / 2
			        break;
				case 2:
					ram_attack = true;
					ram_target = point_direction(x,y,obj_player.x,obj_player.y)
					alarm[0] = game_get_speed(gamespeed_fps) * 2
					break;
			    default:
			        // code here
			        break;
			}
			can_shoot = false
		}
	}
	else if (can_shoot) {
		var _dir = point_direction(x,y,obj_player.x,obj_player.y)
		x += lengthdir_x(vel,_dir)
		y += lengthdir_y(vel,_dir)
	}
}