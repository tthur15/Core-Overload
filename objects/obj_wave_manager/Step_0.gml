if (aviso_recarga > 0) {
    aviso_recarga -= 1;
    aviso_y += 0.25;
}

if(!instance_exists(obj_Enemy)){
	wave_timer -= 1;

	if(wave_timer <= 0){
		global.wave_atual+=1;
		wave_timer = 120;
		
		if ((global.wave_atual - 1) mod 4 == 0) {
			obj_room_changer.changeRoom(Testes)
            exit;
        }
		
		if(global.wave_atual <= array_length(global.waves)){
			spawnWave(global.wave_atual);
		}
		else{
			var _molde = global.waves[array_length(global.waves) - 2];
			var nova_lista = array_create(0);
			
			for (var i = 0; i < array_length(_molde.enemies); i += 2) {
                var _nome_inimigo = _molde.enemies[i];
                var _qtd_nova = _molde.enemies[i + 1] + 2;
                array_push(nova_lista, _nome_inimigo, _qtd_nova);
            }
			
			array_push(nova_lista, "horse", 1);
			
			array_push(global.waves, { enemies: nova_lista });
            spawnWave(global.wave_atual);
		}
	}
}