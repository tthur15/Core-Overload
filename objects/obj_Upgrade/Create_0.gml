upgrades = [
	{ id : "tiro_triplo", nome: "TIRO TRIPLO", custo: 2, comprado: global.tiro_triplo, repetivel: false},
	{ id : "tiro_perfurante", nome: "PERFURACAO", custo: 2, comprado: false, repetivel: true},
	{ id : "ricochete", nome: "RICOCHETE", custo: 2, comprado: false, repetivel: true},
	{ id : "atk_spd", nome: "VELOCIDADE DE ATAQUE", custo: 2, comprado: false, repetivel: true},
	{ id: "energia_up",  nome: "BATERIA +1",  custo: 0, comprado: false, repetivel: false}
]

upgrades = array_shuffle(upgrades);
indice_selecionado = 1;