image_alpha -= 0.005;
if image_alpha <= 0
{instance_destroy(id);}

image_angle = direction;

part_type_orientation(global.part, direction, direction, 0, 0, false);
part_type_alpha3(global.part, image_alpha, image_alpha * 0.5, 0);
part_type_direction(global.part, max(target.xscale_dir,0) * 177, max(target.xscale_dir,0) * 183, 0, 0);

if (target.hspd = target.max_hspd 
|| target.hspd = -target.max_hspd)
&& target.chao
{
	with(target)
	{
	other.x = x + (8.5 * xscale_dir);
	other.y = y
	}
	part_particles_create(global.ps,x,y,global.part,1);
}else{instance_destroy(id);}