upgrades = [
	{ id : "tiro_triplo", nome: "TRIPLE SHOT", desc: "Fires 3 shots at once", custo: 3, comprado: global.tiro_triplo, repetivel: false},
	{ id : "tiro_perfurante", nome: "PIERCING", desc: "Shots pierce +1 enemy", custo: 2, comprado: false, repetivel: true},
	{ id : "ricochete", nome: "RICOCHET", desc: "Shots bounce off walls 1 additional time", custo: 2, comprado: false, repetivel: true},
	{ id : "atk_spd", nome: "ATK SPEED", desc: "Increases shooting speed", custo: 1, comprado: false, repetivel: true},
	{ id: "energia_up",  nome: "BATERY +1", desc: "Increases maximum energy",  custo: 1, comprado: false, repetivel: false}
]

upgrades = array_shuffle(upgrades);
indice_selecionado = 1;