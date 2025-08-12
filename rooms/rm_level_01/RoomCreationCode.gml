gpu_set_tex_filter(false);
start_fullscreen = true;

var _start = function()
{
	window_set_cursor(cr_none);
	window_set_fullscreen(start_fullscreen);
}

var _timer_start = time_source_create(time_source_game, 1, time_source_units_frames, _start);
time_source_start(_timer_start);