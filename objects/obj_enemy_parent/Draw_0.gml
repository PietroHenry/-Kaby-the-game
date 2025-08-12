// Inherit the parent event
event_inherited();

if hp != max_hp && hp > 0
{
	draw_sprite_ext(spr_life_bar_hud_inimigo,0,x - 13,y - sprite_height - 4, 1, 1,0,c_white,1);
	draw_sprite_ext(spr_life_bar_inimigo,0,x - 12,y - sprite_height - 4, hp / max_hp, 1,0,c_white,1);
}