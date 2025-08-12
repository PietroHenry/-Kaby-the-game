if !instance_exists(obj_player) exit;

var _target = obj_player;
health_ratio = _target.hp / _target.max_hp;
bar_width = lerp(bar_width, health_ratio * health_scale, smooth);