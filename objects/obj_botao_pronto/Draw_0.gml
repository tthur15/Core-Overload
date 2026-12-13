var _cx = x + 12;
var _cy = y - 6;
var _w = 48;
var _h = 16;
var _hover = (image_index == 1);

draw_set_color(_hover ? c_white : c_black);
draw_rectangle(_cx - _w - 1, _cy - _h - 1, _cx + _w + 1, _cy + _h + 1, false);

draw_set_color(make_color_rgb(55, 60, 68));
draw_rectangle(_cx - _w, _cy - _h, _cx + _w, _cy + _h, false);

draw_set_font(Font1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(_hover ? c_white : c_ltgray);
draw_text(_cx, _cy - 12, "READY");