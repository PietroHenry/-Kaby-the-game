#region macros
function state_pink_man_falling_player_collision()
{
	var _ground = place_meeting(x, y + 1, obj_wall);
	if (!_ground && vspd > 0) {
        var _player = instance_place(x, y + 1, obj_player);
        if (_player && _player.state != STATE.DANO) {
            vspd = -jump_force;  // Reset vertical momentum
            with (_player) {
                hp = 0;
                alpha = 1;
            }
        }
    }
}

function state_pink_man_hit_detection()
{
	if (instance_place(x, y, obj_hitbox)) {
        damage_dir = point_direction(obj_player.x, obj_player.y, x, y);
        hspd = lengthdir_x(damage_recoil, damage_dir);
        vspd = -2.5;
        damage_time = 0;
		alpha = 1;
        state = state_pink_man_damage;
    }
}

function state_pink_man_player_detection()
{
	var _dist = point_distance(x, y, obj_player.x, obj_player.y);
    if (_dist <= vision) {
        var _line_blocked = collision_line(x, y - 16, obj_player.x, obj_player.y - 16, obj_wall, true, false);
        if (!_line_blocked) {
            state = state_pink_man_persegui;
        }
    }
}

function state_pink_man_ground_detection(_sprite)
{
	var _ground = place_meeting(x, y + 1, obj_wall);
    sprite_index = _ground ? _sprite : spr_enemy_pink_man_fall;
    acel = _ground ? acel_chao : acel_ar;
}
#endregion

function state_pink_man_choose() {
    alarm[0] = irandom_range(20, 240);  // Set random state duration
    state = choose(state_pink_man_idle, state_pink_man_walk);
}

function state_pink_man_idle() {
    state_pink_man_ground_detection(spr_enemy_pink_man_idle);
    
    hspd = lerp(hspd, 0, acel);
    
    state_pink_man_falling_player_collision()
	
	state_pink_man_hit_detection()
    
    state_pink_man_player_detection()
}

function state_pink_man_walk() {
    var _ground = place_meeting(x, y + 1, obj_wall);
    state_pink_man_ground_detection(spr_enemy_pink_man_free);
	
    // Movement and collision
    hspd = lerp(hspd, move_spd * xscale_dir, acel);
    if (hspd != 0) xscale_dir = sign(hspd);
    
    // Wall/ledge reversal
    if (place_meeting(x + sign(hspd), y, obj_wall) || 
       (_ground && !place_meeting(x + (sprite_width * xscale_dir), y + 1, obj_wall))) {
        xscale_dir *= -1;
    }
    
    state_pink_man_falling_player_collision();
    
    state_pink_man_hit_detection();
	
	state_pink_man_player_detection();
}

function state_pink_man_persegui() {
    // Direction and ground
    if (obj_player.x != x) && abs(obj_player.x - x) > hspd * move_spd * xscale_dir
	{xscale_dir = sign(obj_player.x - x);}
    var _ground = place_meeting(x, y + 1, obj_wall);
    state_pink_man_ground_detection(spr_enemy_pink_man_free);
	
    // Jump logic
    var _should_jump = _ground && !place_meeting(x, y - jump_force, obj_wall);
    var _player_above = obj_player.y < y - 16;
    var _projectile_in_path = collision_line(x, y, obj_player.x, obj_player.y, obj_hitbox, false, false);
    var _at_ledge = !place_meeting(x + (sprite_width * xscale_dir), y + 1, obj_wall);
    
    if (_should_jump && (_player_above || _projectile_in_path || _at_ledge))
	{vspd = -jump_force;}
	
	hspd = lerp(hspd, move_spd * 1.25 * xscale_dir, acel);
	
    // Direct collision
    if (instance_place(x + sign(x), y, obj_player)) {
        damage_dir = point_direction(obj_player.x, obj_player.y, x, y);
        hspd = lengthdir_x(damage_recoil, damage_dir);
        vspd = -1.5;
        damage_time = damage_distance / 2;
        state = state_pink_man_damage;
    }
    
    state_pink_man_falling_player_collision();
    
	state_pink_man_hit_detection();
	
    // Exit pursuit if player too far or blocked
    var _dist = point_distance(x, y, obj_player.x, obj_player.y);
    if (_dist > max_vision) {
        state = state_pink_man_choose;
    } else {
        var _line_blocked = collision_line(x, y - 16, obj_player.x, obj_player.y - 16, obj_wall, true, false);
        if (_line_blocked) state = state_pink_man_choose;
    }
}

function state_pink_man_damage() {
    // Simplified sprite selection
    var _ground = place_meeting(x, y + 1, obj_wall);
    state_pink_man_ground_detection(spr_enemy_pink_man_idle);
    
    // Knockback handling
    hspd = lengthdir_x(damage_recoil, damage_dir);
    damage_time = approach(damage_time,damage_distance,1);
    
    state_pink_man_falling_player_collision()
    
    // End damage state
    if (damage_time >= damage_distance) {
        damage_time = 0;
        hspd = 0;
        state = state_pink_man_choose;
    }
}
