xscale = lerp(xscale,xscale_dir,0.1);
yscale = lerp(yscale,yscale_dir,0.1);

draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,image_angle,image_blend,image_alpha);

alpha = lerp(alpha,0,0.1);

if alpha > 0
{
	gpu_set_fog(true, color,0,0);
	draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,image_angle,image_blend,alpha);
	gpu_set_fog(false, color,0,0);
}