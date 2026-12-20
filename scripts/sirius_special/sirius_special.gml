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
			mortis_groundspecial(_phase,spr_mortis_groundspecial_shadow); break;
		case "Nita":
			nita_groundspecial(_phase,noone); break;
		case "Poco":
			poco_capo_counter(_phase, argument[1]); break;
		case "Poco_P":
			Poco_Ground_Special(_phase,spr_poco_capo_counter_shadow); break;
		case "Shelly":
			//sprite_scale = 0.6;
			shelly_special(_phase,spr_shelly_shot_shadow); break;
		case "Spike":
			spike_special(_phase,spr_spike_special_shadow); break;
		default:
			sirius_actual_special(_phase,spr_sirius_HUD);
			break;
	
	
	}	
	
	
}

function sirius_actual_special() {
	//Neutral Special
	/*
	- Hit the button for a silver bullet

	*/
	var run = true;
	var _phase = argument_count > 0 ? argument[0] : attack_phase;
	
	//Timer
	attack_frame = max(--attack_frame, 0);
	//Actions / Cancels

		friction_gravity(ground_friction, grav, max_fall_speed);
	
	//Phases
	if (run)
		{
		switch (_phase)
			{
			case PHASE.start:
				{
				//Animation
				anim_sprite = argument_count > 1 ? argument[1] : spr_colt_groundspecial;
				anim_frame = 0;

		
				attack_frame = 25;
				
				reverse_b();
				return;
				}
			//Startup -> Throw
			case 0:
				{
				
					
				//Animation
				if (attack_frame == 24)
					//invulnerability_set(INV.normal, 5)
					anim_frame = 1;
					
				if (attack_frame == 21)
					anim_frame = 2;
					
				if (attack_frame == 18)
					anim_frame = 3;
					
				if (attack_frame == 15)
					anim_frame = 4;
				
				if (attack_frame == 10)
					{
					anim_frame = 5;
					attack_phase++;
					attack_frame = 33;
					}
				break;
				}
			//Throw -> Finish
			case 1:
				{
				//Projectile
				if (attack_frame == 32){
					
	
					hitbox_create_melee(0,0,0.5,0.5,15,2,2,10,0,0.5,SHAPE.circle,0,FLIPPER.sakurai);
					//Cooldown
					attack_cooldown_set(180);
					
				}
				//Animation
				if (attack_frame == 31)
					anim_frame = 6;

				if (attack_frame == 25)

					anim_frame = 7;
				if (attack_frame == 20)
			
					anim_frame = 8;
				if (attack_frame == 15)
					{
					attack_stop(PLAYER_STATE.idle);
					}
				break;
				}
			}
		}
	//Movement
	move();
	}