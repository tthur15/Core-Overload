var _cx = room_width / 2;
var _cy = 20;

draw_set_font(Font1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_dkgray);
draw_text_transformed(_cx + 2, _cy + 2, "CORE OVERLOAD", 1.8, 1.8, 0);

draw_set_color(c_white);
draw_text_transformed(_cx, _cy, "CORE OVERLOAD", 1.8, 1.8, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);