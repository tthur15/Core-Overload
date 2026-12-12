if(!instance_exists(obj_Enemy)){
	wave_timer -= 1;

	if(wave_timer <= 0){
		wave_atual+=1;
		wave_timer = 120;
		if(wave_atual <= array_length(global.waves)){
			spawnWave(wave_atual);
		}
		else{
			var _ultima = global.waves[array_length(global.waves) - 1];
			var nova_lista = [];
			
			for(var i = 0; i < array_length(_ultima.enemies); i+=2){
				var _nome_inimigo = _ultima.enemies[i];
				var qtd_nova = _ultima.enemies[i + 1] + 2;
				
				array_push(nova_lista, _nome_inimigo , qtd_nova);
			}
			
		array_push(global.waves, {enemies : nova_lista});
		spawnWave(wave_atual);
		}
	}
}