if !instance_exists(obj_player) exit;

var _y = display_get_gui_height() - sprite_get_height(spr_hud_vida) * health_scale;

draw_sprite_ext(spr_hud_barra_dano, 0, 1.5, _y, bar_width, health_scale, 0, c_white, 1);
draw_sprite_ext(spr_hud_barra_vida, 0, 1.5, _y, health_ratio * health_scale, health_scale, 0, c_white, 1);
draw_sprite_ext(spr_hud_vida, 0, 0, _y, health_scale, health_scale, 0, c_white, 1);