function sirius_special()
	{
		
	
	var _phase = argument_count > 0 ? argument[0] : attack_phase;
	
	
	if (_phase == PHASE.start && attack_frame == 0) {
		vfx_create_color(spr_sirius_transform,1,0,20,x,y+10,2.5,0,"VFX_Layer");
	};
	
	
	switch (copied_char) {
		case "Colt":
			colt_special(_phase,spr_colt_groundspecial_shadow); break;
		case "Crow":
			crow_special(_phase,spr_crow_daggertoss_shadow); break;
		case "Darryl":
			darryl_groundspecial(_phase,spr_darryl_ground_special_shadow); break;
		case "El Primo":
			El_Primo_Shine(_phase,spr_primo_shine_shadow); break;
		case "Leon":
			leon_special(_phase,spr_leon_invis_shadow); break;
		case "Mortis":
			mortis_groundspecial(_phase,noone); break;
		case "Nita":
			nita_groundspecial(_phase,noone); break;
		case "Poco":
			//broken
			poco_capo_counter(_phase); break;
		case "Poco_P":
			Poco_Ground_Special(_phase,spr_poco_chargeshot_1shadow); break;
		case "Shelly":
			shelly_special(_phase,spr_shelly_shot_shadow); break;
		case "Spike":
			spike_special(_phase,spr_spike_special_shadow); break;
		default:
			attack_stop();
			break;
	
	
	}	
	
	
}	