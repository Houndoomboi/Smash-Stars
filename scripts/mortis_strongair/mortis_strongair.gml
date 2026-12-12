function mortis_strongair()
	{
	//Forward Special
	/*
	- Multihit attack
	- Can be slightly angled
	- The final hit bounces off opponents
	*/
	var run = true;
	var _phase = argument_count > 0 ? argument[0] : attack_phase;
	//Timer
	attack_frame = max(--attack_frame, 0);
	//Phases
	if (run)
		{
		switch (_phase)
			{
			case PHASE.start:
				{
				//Animation
				anim_sprite = spr_mortis_strongair;
				anim_frame = 0;
				anim_speed = 0;
				landing_lag = 20;
		
				attack_frame = 15;
				return;
				}
			//Startup
			case 0:
				{
				//Animation
				if (attack_frame == 10)
					anim_frame = 1;
				if (attack_frame == 5)
					anim_frame = 2;
			
				if (attack_frame == 0)
					{
					//Animation
					anim_frame = 3;
				
					attack_frame = 10;
					attack_phase++;
				
					//VFX
					var _vfx = vfx_create(spr_dust_dash_medium, 1, 0, 34, x, (bbox_bottom - 1) - 1, 2, 0, "VFX_Layer_Below");
					_vfx.vfx_xscale = 2 * facing;
				
					//Initial hit
					var _hitbox = hitbox_create_magnetbox(4, 4.5, 1.5, 0.6, 1, 5, 32, 0, 15, 1, SHAPE.square, 0);
					_hitbox.hit_vfx_style = HIT_VFX.slash_weak;
					}
				break;
				}
			//Rush
			case 1:
				{
				speed_set(12 * facing, 0);
			
				if check_ledge_grab() return;
			
				//Animation / Looping hits
				if (attack_frame % 3 == 0)
					{
					anim_frame++;
					if (anim_frame > 5)
						{
						anim_frame = 3;
						}
					hitbox_group_reset_all();
					var _hitbox = hitbox_create_magnetbox(4, 4.5, 1.5, 0.6, 1, 3, 15, 1, 15, 3, SHAPE.square, 0);
					_hitbox.hit_sfx = snd_hit_weak1;
					_hitbox.hit_vfx_style = HIT_VFX.slash_weak;
					}
			
				//Final Hit
				if (attack_frame == 0)
					{
					anim_frame = 6;
					attack_phase++;
					attack_frame = 30;
				
					var _hitbox = hitbox_create_melee(4, 4.5, 1.5, 0.6, 5, 9, 0.8, 15, 50, 6, SHAPE.square, 1);
					_hitbox.hit_vfx_style = HIT_VFX.slash_medium;
				
					speed_set(0, -1, false, false);
					}
				break;
				}
			//Endlag
			case 2:
				{
				//Bounce back
				if (attack_frame == 25 && hitbox_group_connected(1))
					{
					speed_set(-5 * facing, -7, false, false);
					attack_frame = 7; //Whiff lag
					}
				if (attack_frame < 25)
					{
					friction_gravity(air_friction, 0.3, max_fall_speed);
					}
			
				//Animation
				if (attack_frame == 17)
					anim_frame = 8;
				if (attack_frame == 5)
					anim_frame = 9;
		
				if (attack_frame == 0)
					{
					attack_stop(PLAYER_STATE.aerial);
					}
				break;
				}
			}
		}
	//Movement
	move();


	}

/* Copyright 2025 Springroll Games / Yosi */