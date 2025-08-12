global.view_width  = RESOLUTION_WIDTH  / RESOLUTION_SCALE;
global.view_height = RESOLUTION_HEIGHT / RESOLUTION_SCALE;
view_target = obj_player;
view_cam = 0;
view_spd = 0.1;
camera_set_view_target(view_camera[view_cam],view_target);
window_set_size(global.view_width * RESOLUTION_SCALE, global.view_height * RESOLUTION_SCALE);
surface_resize(application_surface, global.view_width * RESOLUTION_SCALE, global.view_height * RESOLUTION_SCALE);
display_set_gui_size(global.view_width,global.view_height);

var _timer_center = time_source_create(time_source_game, 1, time_source_units_frames, window_center);
time_source_start(_timer_center);