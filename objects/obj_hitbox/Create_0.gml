collision_list = ds_list_create();
hitbox_list = ds_list_create();
var _c = instance_place_list(x,y,obj_enemy_parent,collision_list,false);

if (_c > 0)
{
	for (var _i = 0;_i < ds_list_size(collision_list);_i++)
	{
		var _target = collision_list[| _i];
		if (!ds_list_find_index(hitbox_list, _target))
		{
			ds_list_add(hitbox_list,_target);
			with(_target)
			{hp -= obj_player.dano;}
		}
	}
}