  #region CONTROLES
	 var _right = keyboard_check(ord("D")) || keyboard_check(vk_right);
	 var _left = keyboard_check(ord("A")) || keyboard_check(vk_left);
	 var _up = keyboard_check(ord("W")) || keyboard_check(vk_up);
	 var _down = keyboard_check(ord("S")) || keyboard_check(vk_down);
 #endregion
  
  global.energia = min(global.energia, global.energia_max);
  
  #region SOBRECARGA
 if(global.energia ==0){
	 if (!global.sobrecarga) {
        audio_play_sound(snd_sobrecarga, 3, false); // Toca só no exato instante que entra em Sobrecarga!
     }
	 global.sobrecarga = true;
	 image_blend = choose(c_yellow, c_red, c_white);
 }
 else{
	 global.sobrecarga = false;
	 image_blend = c_white
 }
 
 var vel_sobrecarga = global.sobrecarga ? spd * 1.4 : spd
 #endregion
 
 #region Movimentação
	 var _horizontal = _right - _left;
	 var _vertical = _down - _up;
	 
	  if(_horizontal != 0 or _vertical !=0){
		 if (!audio_is_playing(snd_footsteps)) {
			 var _som = audio_play_sound(snd_footsteps, 1, false);
			 audio_sound_pitch(_som, random_range(0.9, 1.1));
			 audio_sound_gain(_som, 0.25, 0);
		 }
	  }
	 
	 var _velX = 0;
	 var _velY = 0;
	
	 if(_horizontal != 0 or _vertical !=0){
		 var _dir = point_direction(0, 0, _horizontal, _vertical);
		 _velX = lengthdir_x(vel_sobrecarga, _dir);
		 _velY = lengthdir_y(vel_sobrecarga, _dir);
		 if(_vertical > 0){
			 sprite_index = spr_player_walking
		 }
		 else if(_vertical < 0){
			 sprite_index = spr_player_walking_back
		 }
		 else if (_horizontal !=0){
			 sprite_index = spr_player_walking_side
			 image_xscale = sign(_horizontal);
		 }
	 } else {
		 if (sprite_index == spr_player_walking) {
			 sprite_index = spr_player_idle
		 } else if (sprite_index == spr_player_walking_back) {
			 sprite_index = spr_player_idle_back
		 } else if (sprite_index == spr_player_walking_side) {
			 sprite_index = spr_player_idle_side
		 }
	 }
 
	 move_and_collide(_velX, _velY, obj_wall);
	 
	 
 #endregion
 
 if(invencivel >0) invencivel -=1;
 
 if(global.energia < 0){
	global.energia_max = 5;
	global.energia = global.energia_max;
    global.sobrecarga = false;
    global.tiro_triplo = false;
    global.tiro_perfurante = 1;
    global.ricochete = 0;
    
    room_goto(rm_menu);
    exit; 
 }