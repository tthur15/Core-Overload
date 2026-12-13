draw_self()
#macro UPGRADE_AMOUNT 5
#macro UPGRADE_OFFSET 150

#region MASK
	gpu_set_blendenable(false)
	gpu_set_colourwriteenable(false,false,false,true)
	draw_set_alpha(0)
	draw_rectangle(0,0,room_width,room_height,false)
	draw_set_alpha(1)
	draw_sprite(spr_mask,0,x,y)
	gpu_set_blendenable(true)
	gpu_set_colourwriteenable(true,true,true,true)
#endregion

//Draw the sprite
gpu_set_blendmode_ext(bm_dest_alpha,bm_inv_dest_alpha)
gpu_set_alphatestenable(true)

var _crank = -obj_crank.total / 360

draw_set_halign(fa_center);

for (var i = 0; i < UPGRADE_AMOUNT; i++) {
	var _x = x + (_crank*UPGRADE_OFFSET) + ((i-1)*UPGRADE_OFFSET);
	var _item = upgrades[i];
	
	if (i == 1-round(_crank)) {
		draw_sprite(spr_upgrade_red,0,_x,y)
	}
	else {
		draw_sprite(spr_upgrade,0,_x,y)
	}
	
	draw_set_colour(c_white);
	draw_text(_x, y+10, _item.nome);
	
	if (_item.comprado) {
		draw_set_color(c_lime);
		draw_text(_x, y + 35, "COMPRADO");
	} else {
		draw_set_color(c_yellow);
		draw_text(_x, y + 35, "Custo: " + string(_item.custo));
	}
}

gpu_set_alphatestenable(false)
gpu_set_blendmode(bm_normal)

draw_set_color(c_lime);

draw_set_halign(fa_left)
draw_text(10, 10, "Energia: " + string(global.energia));
draw_text(10, 30, "Selecionado: " + string(indice_selecionado) + " (" + upgrades[indice_selecionado].nome + ")");
draw_set_color(c_white);