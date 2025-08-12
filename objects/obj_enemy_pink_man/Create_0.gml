event_inherited();
randomise();
skill = irandom_range(5,20)
skill_negativa = skill div 2;

max_hp = 15;
move_spd = 3;
max_vision = 512;
dano = 5;
jump_force = 5.5;

/*
while(skill > 0)
{
	var _choose_skill = choose(max_hp,move_spd,max_vision,dano,jump_force);
	_choose_skill++
	skill--
}

*/
while(skill_negativa > 0)
{
	var _choose_skill_negativa = choose(max_hp,move_spd,max_vision,dano,jump_force);
	var _choose_skill_positiva = choose(max_hp,move_spd,max_vision,dano,jump_force);
	_choose_skill_negativa--
	_choose_skill_positiva++
	skill_negativa--
}

hp = max_hp;
vision = max_vision / 2;

state = state_pink_man_choose;