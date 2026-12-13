 var _x = display_get_gui_width() / 2; 

draw_set_halign(fa_center);
draw_text(_x, 20, "Wave: " + string(global.wave_atual));
draw_set_halign(fa_left)
draw_text(20, 40, "Inimigos restantes: " + string(instance_number(obj_Enemy)));

if (aviso_recarga > 0) {
    var _alpha = min(1, aviso_recarga / 30);
    var _cx = display_get_gui_width() / 2;
    var _cy = 45 - aviso_y;
    
    draw_set_alpha(_alpha);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_black);
    draw_text(_cx + 2, _cy + 2, "+2 ENERGY RECHARGED!");
    
    draw_set_color(c_lime);
    draw_text(_cx, _cy, "+2 ENERGY RECHARGED!");

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}
