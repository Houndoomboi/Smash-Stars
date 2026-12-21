///The HUD script for adding spark cancels
function poco_stance_hud()
	{
	var _args = argument[0];
	var _x = _args[@ 0];
	var _y = _args[@ 1];
	var _player = _args[@ 2];
	var _alpha = _args[@ 3];
	
	var _stance = character_data_get(character, CHARACTER_DATA.name);
	if (_stance == "Poco")
	{
	draw_sprite_ext(spr_poco_dacapoicon, 0, _x + 87.5, _y + 33, 1, 1, 0, c_white, _alpha);
	}
	else if (_stance == "Poco_P")
	{
	draw_sprite_ext(spr_poco_prestoicon, 0, _x + 87.5, _y + 33, 1, 1, 0, c_white, _alpha);
	}
	return;
	}
/* Copyright 2025 Springroll Games / Yosi */