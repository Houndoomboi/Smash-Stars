///@category Stages
/*
This script defines the data used for each stage.
*/
function stage_data_get_all()
	{
	static _data = 
		[
		stage_define
			(
			"Darryl's Ship",
			stage_darrylship_init,
			rm_darrylship,
			spr_stage_darrylship_icon,
			["texture_stage_peak"],
			0
			),
		stage_define
			(
			"El Primo's Ring",
			stage_primoring_init,
			rm_primoring,
			spr_stage_primoring_icon,
			["texture_stage_islands"],
			0
			),
		stage_define
			(
			"Gem Mine",
			stage_gemmine_init,
			rm_gemmine,
			spr_stage_gemmine_icon,
			["texture_stage_desert"],
			0
			),
		stage_define
			(
			"Giftshop",
			stage_giftshop_init,
			rm_stage_giftshop,
			spr_stage_giftshop_icon,
			["texture_stage_campground"],
			0
			),
		stage_define
			(
			"Ranger Ranch",
			stage_ranch_init,
			rm_stage_ranger_ranch,
			spr_stage_ranch_icon,
			["texture_stage_desert"],
			0
			),
		stage_define
			(
			"Swamp of Love",
			stage_loveswamp_init,
			rm_stage_loveswamp,
			spr_stage_loveswamp_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Rumble Jungle",
			stage_rumblejungle_init,
			rm_rumblejungle,
			spr_stage_rumblejungle_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Mortis' Mortuary",
			stage_mortuary_init,
			rm_mortuary,
			spr_stage_mortuary_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Bull's Diner",
			stage_diner_init,
			rm_stage_diner,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Bizarre Circus",
			stage_bizarre_circus_init,
			rm_stage_bizarre_circus,
			spr_stage_bizzare_circus_icon,
			["texture_stage_factory"],
			0
			),
			
			
		//Target Practice Stages (They all need to be defined)
		
		
		stage_define
			(
			"Target Practice!",
			stage_target_init,
			rm_stage_target,
			spr_target_icon,
			["texture_stage_factory"],
			0
			),
			
		stage_define
			(
			"Shelly's Target Practice!",
			stage_target_init,
			rm_stage_target_shelly,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
			
		stage_define
			(
			"Spikes's Target Practice!",
			stage_target_init,
			rm_stage_target_spike,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
			
		stage_define
			(
			"Colt's Target Practice!",
			stage_target_init,
			rm_stage_target_colt,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"El Primo's Target Practice!",
			stage_target_init,
			rm_stage_target_primo,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Crow's Target Practice!",
			stage_target_init,
			rm_stage_target_crow,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Nita's Target Practice!",
			stage_target_init,
			rm_stage_target_nita,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Mortis' Target Practice!",
			stage_target_init,
			rm_stage_target_mortis,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Poco's Target Practice!",
			stage_target_init,
			rm_stage_target_poco,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Darryl's Target Practice!",
			stage_target_init,
			rm_stage_target_darryl,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Leon's Target Practice!",
			stage_target_init,
			rm_stage_target_leon,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		stage_define
			(
			"Sirius' Target Practice!",
			stage_target_init,
			rm_stage_target_sirius,
			spr_stage_diner_icon,
			["texture_stage_factory"],
			0
			),
		
	    ];
	return _data;
	}
/* Copyright 2025 Springroll Games / Yosi */