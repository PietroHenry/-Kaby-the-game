if distance_to_object(obj_player) <= dist
{image_alpha = lerp(image_alpha,1,0.001)}else{image_alpha = lerp(image_alpha,0,0.1)}

draw_self();