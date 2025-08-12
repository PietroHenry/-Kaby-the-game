event_inherited();

mask_index = spr_player_idle;

#region statis
max_hp = 100;
hp = max_hp;
dano_meelee = 5;
dano = 0;
#endregion

#region movimentação
move_dir = noone;
move_spd = 0;
#endregion

#region jump var
coiote_time = 0;
coiote_time_max = 10;
#endregion

state = STATE.IDLE;

enum STATE
{
	IDLE,
	FREE,
	COMBAT,
	DANO,
	WIN
}

chao = place_meeting(x,y+1,obj_wall);
timer_win = time_source_create(time_source_game, 240, time_source_units_frames, room_goto_next)
win = false;