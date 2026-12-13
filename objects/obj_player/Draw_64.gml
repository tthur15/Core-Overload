#macro TEXT_X 60
#macro TEXT_Y -40
#macro OUTLINE 2
draw_sprite_ext(spr_energy,0,2,2,2,2,0,c_white,1)
draw_set_font(FontEnergy)
draw_set_colour(c_white)
draw_text(TEXT_X, TEXT_Y+OUTLINE, $"x{global.energia}");
draw_text(TEXT_X, TEXT_Y-OUTLINE, $"x{global.energia}");
draw_text(TEXT_X+OUTLINE, TEXT_Y, $"x{global.energia}");
draw_text(TEXT_X-OUTLINE, TEXT_Y, $"x{global.energia}");
draw_set_colour(c_black);
draw_text(TEXT_X, TEXT_Y, $"x{global.energia}");
draw_set_font(Font1)