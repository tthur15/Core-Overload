global.energia = min(global.energia + 2, global.energia_max);
audio_play_sound(snd_botao, 2, false);
obj_room_changer.changeRoom(Room1)
