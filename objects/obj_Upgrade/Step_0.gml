 var _crank = -obj_crank.total/360;
 indice_selecionado = clamp(1 - round(_crank), 0, UPGRADE_AMOUNT - 1);
 
 var clicou_centro = mouse_check_button_pressed(mb_left) and point_in_rectangle(mouse_x, mouse_y, x - 60, y - 80, x + 60, y + 80);
 
 if(clicou_centro){
	 var _item = upgrades [indice_selecionado];
	 
	 if(!_item.comprado and global.energia >= _item.custo){
		 global.energia -= _item.custo;
		 if(!_item.repetivel){
			_item.comprado = true;
		 }
		 
		 switch(_item.id){
			 case "tiro_triplo":
				global.tiro_triplo = true;
				break;
			case "tiro_perfurante":
				global.tiro_perfurante +=1;
				break;
			case "ricochete":
				global.ricochete +=1;
				break;
			case "atk_spd":
				global.atkSpd += 0.25;
				break
			case "energia_up":
				global.energia_max += 1;
                global.energia += 1;
				room_goto(Room1);
                break;
		 }
	 }
 }