if instance_exists(target)
{
	if (bbox_bottom >= target.bbox_bottom) {
	    sprite_index = spr_one_way;
	}else{sprite_index = -1;}
	
	if !reforco
	{
		with(target)
		{
			var _down = keyboard_check_pressed(ord("S")) or keyboard_check_pressed(vk_down);
			if _down
			{other.sprite_index = -1;}
		}
	}
}