function Darryl_Jab()
	{
	//Jab for El Primo
	/*
	- Press the button multiple times to continue the combo
	- The first two hits can be canceled into tilts
	*/
	var run = true;
	var _phase = argument_count > 0 ? argument[0] : attack_phase;
	//Timer
	attack_frame = max(--attack_frame, 0);
	friction_gravity(ground_friction, grav, max_fall_speed);
	//Canceling
	if (run && cancel_air_check()) then run = false;
	//Phases
	if (run)
		{
		switch (_phase)
			{
			case PHASE.start:
				{
				//Animation
				anim_sprite = spr_darryl_ground_weak;
				anim_speed = 0;
				anim_frame = 0;
		
				attack_frame = 4;
				return;
				}
			//First Jab Startup
			case 0:
				{
					if (attack_frame == 4)
					anim_frame = 1;	
					if (attack_frame == 2)
					anim_frame = 2;	
					
				if (attack_frame == 0)
					{
					anim_frame = 3;
					attack_phase++;
					attack_frame = 8;
					game_sound_play(snd_punch0);
					speed_set(facing * 2, 0, true, false);
					var _hitbox = hitbox_create_melee(40, 8, 0.7, 0.5, 2, 4, 0, 2, 75, 4, SHAPE.square, 0);
					_hitbox.knockback_state = PLAYER_STATE.flinch;
					_hitbox.can_be_parried = false;
					game_sound_play(prng_choose(1, snd_hit_strongfist, snd_hit_wind));
					_hitbox.custom_hitstun = 13;
					_hitbox.can_lock = true;
					}
				break;
				}
			//First Jab Active
			case 1:
				{
					if (attack_frame == 6)
					anim_frame = 4;
				if (attack_frame == 0)
					{
					attack_phase++;
					attack_frame = 6;
					}
				break;
				}
			//First Jab Endlag
			case 2:
				{
				//Animation
				if (attack_frame == 6)
					anim_frame = 12;	
					if (attack_frame == 4)
					anim_frame = 30;	
					if (attack_frame == 2)
					anim_frame = 31;	
			
				
				//Continue to next jab
				if (input_pressed(INPUT.attack, 12)) || (attack_connected() && input_held(INPUT.attack))
					{
					anim_frame = 5;
					attack_phase++;
					attack_frame = 3;
					}
				//Auto end
				else if (attack_frame == 0)
					{
					attack_stop(PLAYER_STATE.idle);
					}
				break;
				}
			//Second Jab Startup
			case 3:
				{
				if (attack_frame == 0)
					{
					//Continue jab combo
					anim_frame = 6;
					attack_phase++;
					attack_frame = 3;
					game_sound_play(snd_punch1);
					speed_set(facing * 3, 0, false, false);
					var _hitbox = hitbox_create_magnetbox(60, -8, 0.85, 0.7, 2, 3, 14, 5, 16, 4, SHAPE.circle, 1);
					_hitbox.hit_vfx_style = HIT_VFX.normal_weak;
					_hitbox.can_be_parried = false;
					_hitbox.can_lock = true;
					}
				break;
				}
			//Second Jab Active
			case 4:
				{
				if (attack_frame == 0)
					{
					attack_phase++;
					attack_frame = 16;
					}
				break;
				}
			//Second Jab Endlag
			case 5:
				{
				//Animation
				anim_frame = 8;
			
				
				//Continue to next jab
				if (input_pressed(INPUT.attack, 12)) || (attack_connected() && input_held(INPUT.attack))
					{
					attack_phase++;
					attack_frame = 8;
					anim_frame = 9;
					}
				//Auto end
				else if (attack_frame == 0)
					{
					attack_stop(PLAYER_STATE.idle);
					}
				break;
				}
			//Third Jab Startup
			case 6:
				{
				if (attack_frame == 6)
					anim_frame = 10;
				if (attack_frame == 4)
					anim_frame = 11;
				if (attack_frame == 2)
					anim_frame = 12;
				if (attack_frame == 0)
					{
					anim_frame = 13;
					attack_phase++;
					attack_frame = 15;
					game_sound_play(snd_punch0);
					speed_set(facing * 6, 0, false, false);
					var _hitbox = hitbox_create_melee(80, -5, 1.5, 0.6, 9, 10, 0.4, 5, 40, 4, SHAPE.square, 2);
					_hitbox.hit_vfx_style = HIT_VFX.normal_medium;
					_hitbox.hit_sfx = snd_hit_strong2;
					}
				break;
				}
			//Third Jab Active
			case 7:
				{
				if (attack_frame == 0)
					{
					anim_frame = 14;
					attack_phase++;
					attack_frame = 10;
					}
				break;
				}
			//Third Jab Endlag
			case 8:
				{
				if (attack_frame == 10)
					anim_frame = 28;
				if (attack_frame == 8)
					anim_frame = 29;
				if (attack_frame == 6)
					anim_frame = 30;
				if (attack_frame = 4)
					anim_frame = 31;
				if (attack_frame == 0)
					{
					attack_stop(PLAYER_STATE.idle);
					}
				break;
				}
			}
		}
	//Movement
	move_grounded();
	}
/* Copyright 2025 Springroll Games / Yosi */