//sistema de particula
global.ps = part_system_create();
part_system_draw_order(global.ps, true);

//part
global.part = part_type_create();
part_type_shape(global.part, pt_shape_sphere);
part_type_size(global.part, 0.01, 0.25, -0.01, 0);
part_type_scale(global.part, 2, 1);
part_type_speed(global.part, 5, 5, 0, 0);
part_type_direction(global.part, 145, 150, 0, 0);
part_type_gravity(global.part, 0, 270);
part_type_orientation(global.part, 0, 0, 0, 0, false);
part_type_colour3(global.part, $0000FF, $00FFF6, $9BFFFB);
part_type_alpha3(global.part, 1, 1, 1);
part_type_blend(global.part, true);
part_type_life(global.part, 20, 50);