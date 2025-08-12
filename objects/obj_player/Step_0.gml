#region Controles
	var _right	 = noone;
	var _left	 = noone;
	var _combat	 = noone;
	
	if gamepad_is_connected(global.gamepad_id)
	{
		_right	 = gamepad_axis_value(global.gamepad_id,gp_axislh) > AXIS_DEADZONE || gamepad_button_check(global.gamepad_id,gp_padr);
		_left	 = gamepad_axis_value(global.gamepad_id,gp_axislh) < -AXIS_DEADZONE || gamepad_button_check(global.gamepad_id,gp_padl);
		_combat	 = gamepad_button_check(global.gamepad_id,gp_face3);
	}else{
		_right	 = keyboard_check(ord("D")) || keyboard_check(vk_right);
		_left	 = keyboard_check(ord("A")) || keyboard_check(vk_left);
		_combat	 = keyboard_check(ord("E")) || mouse_check_button(mb_left);
	}
	
	var _move = _right - _left;
#endregion

#region chao
chao = place_meeting(x,y+1,obj_wall);

if chao
{
	coiote_time = coiote_time_max;
	acel = acel_chao;
	jump = false;
}else{
	coiote_time = max(coiote_time-1,0);
	acel = acel_ar;
}
#endregion

var _co_jump = function()
{
	var _jump		 = noone;
	var _jump_down	 = noone;
	
	if gamepad_is_connected(real(global.gamepad_id))
	{
		_jump		 = gamepad_button_check_pressed(global.gamepad_id,gp_face1) || gamepad_button_check_pressed(global.gamepad_id,gp_padu);
		_jump_down	 = gamepad_button_check(global.gamepad_id,gp_face1) || gamepad_button_check(global.gamepad_id,gp_padu);
	}else{
		_jump		 = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"));
		_jump_down	 = keyboard_check(vk_space)			|| keyboard_check(ord("W"));
	}
	
	if (!_jump_down && vspd < 0 && jump)
	{vspd = max(vspd, -jump_force / 2);}
	
	if _jump && (chao || coiote_time > 0)
	{
		coiote_time = 0;
		xscale = (0.5 * xscale_dir);
		yscale = 2;
		jump = true;
		vspd -= jump_force;
	}
}

var _enemy = instance_place(x+hspd,y+1,obj_enemy_parent);
var _collision_e = instance_place(x,y+1+vspd,obj_enemy_parent);

switch(state)
{
	#region estado: parado
	case STATE.IDLE:
		if chao {sprite_index = spr_player_idle;}
		else{sprite_index = spr_player_fall;}
		hspd = lerp(hspd, 0, acel);
		
		_co_jump()
		
		if _move != 0
		{state = STATE.FREE;}
		
		if _combat
		{
			xscale = xscale_dir;
			yscale = yscale_dir;
			image_index = 0;
			state = STATE.COMBAT;
		}
		
		if (!chao && vspd > 0)
		{
			if (_collision_e)
			{
				vspd = 0;
				vspd -= jump_force;
				_collision_e.hp -= dano_meelee * 4
			}
		}
		
		if (_enemy)
		{
			if instance_exists(_enemy) && _enemy.y - _enemy.sprite_height <= y
			{
				if _enemy.object_index != obj_barrios
				{
					hspd = 0;
					vspd = -2.5;
					hp -= _enemy.dano;
					damage_dir = point_direction(_enemy.x,_enemy.y,x,y);
					alpha = 1;
					state = STATE.DANO;
				}
			}
		}
		
		if instance_place(x,y,obj_next_level) || !instance_exists(obj_entites_parent)
		{state = STATE.WIN;}
	break;
	#endregion

	#region estado: livre
	case STATE.FREE:
		if chao {sprite_index = spr_player_free;}else
		{sprite_index = spr_player_fall;}
		hspd = lerp(hspd, max_hspd * (_move), acel)
		
		_co_jump()
		
		if _move != 0
		{xscale_dir = _move}
		
		if _move == 0
		{state = STATE.IDLE}
		
		if _combat
		{
			xscale = xscale_dir;
			yscale = yscale_dir;
			image_index = 0;
			state = STATE.COMBAT;
		}
		
		if (!chao && vspd > 0)
		{
			if (_collision_e)
			{
				vspd = 0;
				vspd -= jump_force;
				_collision_e.hp -= dano_meelee * 4
			}
		}
		
		if (_enemy)
		{
			if instance_exists(_enemy) && _enemy.y - _enemy.sprite_height <= y
			{
				if _enemy.object_index != obj_barrios
				{
					alpha = 1;
					hspd = 0;
					vspd = -2.5;
					hp -= _enemy.dano;
					damage_dir = point_direction(_enemy.x,_enemy.y,x,y);
					alpha = 1;
					state = STATE.DANO;
				}
			}
		}
		
		if instance_place(x,y,obj_next_level) || !instance_exists(obj_entites_parent)
		{state = STATE.WIN;}
	break;
	#endregion
	
	#region estado: combat
	case STATE.COMBAT:
		sprite_index = spr_player_combat;
		if abs(hspd) = max_hspd
		{dano = dano_meelee * 3}else{dano = dano_meelee}
	    if (!instance_exists(obj_hitbox)) {
			instance_create_layer(x + (20 * xscale) + hspd, y + vspd, layer, obj_hitbox, {visible : false});
	    }else
		{
			obj_hitbox.x = (x + (20 * xscale)) + hspd;
			obj_hitbox.y = y + vspd;
		}
		
		if (!chao && vspd > 0)
		{
			if (_collision_e)
			{
				vspd = 0;
				vspd -= jump_force;
				_collision_e.hp -= dano_meelee * 4
			}
		}
		
		if (_enemy)
		{
			if instance_exists(_enemy) && _enemy.y - _enemy.sprite_height <= y
			{
				if _enemy.object_index != obj_barrios
				{
					if instance_exists(obj_hitbox)
					{
						dano = 0;
						instance_destroy(obj_hitbox);
					}
					alpha = 1;
					hspd = 0;
					vspd = -2.5;
					hp -= _enemy.dano;
					damage_dir = point_direction(_enemy.x,_enemy.y,x,y);
					alpha = 1;
					state = STATE.DANO;
				}
			}
		}
		
	    if (image_index >= image_number - 1)
	    {
			if instance_exists(obj_hitbox)
			{
				dano = 0;
				instance_destroy(obj_hitbox);
			}
			
			if _combat
			{
				if abs(hspd) != max_hspd && chao
				{hspd = 0;}
				if chao 
				{hspd = lerp(hspd,0,acel);}
				state = STATE.COMBAT;
				break;
			}
			
	        if _move == 0 {state = STATE.IDLE;}else
			{
				if abs(hspd) != max_hspd
				{hspd = 0;}
				hspd = lerp(hspd,0,acel);
				state = STATE.FREE;
			}
	    }
	break;
	#endregion
	
	#region estado: dano
	case STATE.DANO:
		if chao {sprite_index = spr_player_idle;}
		else{sprite_index = spr_player_fall;}
		hspd = lengthdir_x(damage_recoil,damage_dir);
		
		damage_time = approach(damage_time,damage_distance,1);
		
		if (!chao && vspd > 0)
		{
			if (_collision_e)
			{
				vspd = 0;
				vspd -= jump_force;
				_collision_e.hp -= dano_meelee * 4
			}
		}
		
		if (damage_time >= damage_distance)
		{
			damage_time = 0;
			hspd = 0;
			state = STATE.IDLE;
		}
	break;
	#endregion
	
	#region estado: vitoria
	case STATE.WIN:
		if chao 
		{
			if hspd = 0 && vspd = 0
			{sprite_index = spr_player_idle;}else 
			if hspd != 0 || vspd != 0
			{sprite_index = spr_player_free;}
		}else if !chao{sprite_index = spr_player_fall;}
		
		if chao && !win
		{
			time_source_start(timer_win);
			win = true;
		}
		
		if (!chao && vspd > 0)
		{
			if (_collision_e)
			{
				vspd = 0;
				vspd -= jump_force;
				_collision_e.hp -= dano_meelee * 4
			}
		}
		
		if y >= room_height
		{
			time_source_reset(timer_win);
			time_source_pause(timer_win);
			room_goto_next();
		}
	break;
	#endregion
}