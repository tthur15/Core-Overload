 var _x = display_get_gui_width() / 2; 

draw_set_halign(fa_center);
draw_text(_x, 20, "Wave: " + string(global.wave_atual));
draw_set_halign(fa_left)
draw_text(20, 40, "Inimigos restantes: " + string(instance_number(obj_Enemy)));
