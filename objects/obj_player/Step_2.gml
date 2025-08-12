if (abs(hspd) = max_hspd) 
&& chao 
&& (xscale < 1.2) && (xscale > -1.2)
&& instance_number(obj_particula) < 10
{instance_create_layer(x,y,layer,obj_particula,{visible : false})}

event_inherited();

if y > room_height + sprite_height || hp <= 0
{room_restart()}