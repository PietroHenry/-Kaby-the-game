if hp < 1
{
	repeat(irandom_range(5,10))
	{instance_create_layer(x,y,layer,obj_frac_barril);}
	instance_destroy(id);
}