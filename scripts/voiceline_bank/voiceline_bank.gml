/*
Reminder that this is optional and you can still just put the sounds directly in
I did this so it is easy to change out sounds in the future, instead of having to go
through a lot of scripts (and I also built in randomization so you dont have to make more scripts.)

How to use: 

call voiceline().character.attack to get the related voiceline
Ex: shelly ground special would be voiceline().shelly.ground_special

since knockout lines were hardcoded differently, you need to do
voiceline().character.knockout[0] and voiceline().character.knockout[1] instead.


How to add:

for a new chatracter, just copy and paste one of the older ones below
to add lines, give it a name, then the sound
ex: air_strong: sound1,
for a random line, do r([]) around a list of sounds
ex: taunt: r([sound1,sound2]),

for hurt and knockout lines, copy a previous chatacter and change the values
*/



function voiceline() {
	
	_voiceline = {
		shelly: {
			hurt: function(){game_sound_play(r([Shelly_hurt, snd_hit_strongfist, snd_hit_strong2]))},
			knockout: [ShellyDie_1,ShellyDie_2],
			taunt: r([BlingBling, Shelly_Haha, Asimigusta]),
			ground_strong: Shelly_BOOM,
			ground_special: Shotgun,
		},
		
		colt: {
			hurt: function(){game_sound_play(r([Colt_Hurt_1, Colt_Hurt_2, snd_hit_strong2]))},
			knockout: [ColtDie_1,ColtDie_2],
			taunt: r([ColtTaunt, Colt_Noobvl]),
			air_special: PistolFire,
		
		},
		
		spike: {
			unused_top_secret_voiceline: SpikeVoiceline1,
			ground_special: SpikeBomb,
			ground_strong: SpikeGrow,
		},
		
		crow: {
			hurt: function(){game_sound_play(r([Crow_HurtSFX, Crow_HurtSFX_2, snd_hit_strong2]))},
			knockout: [Crow_Clipped,Crow_Clipped],
			taunt: r([TalkisCheapVFX, BossofBossesVFX]),
			ground_special: Crow_DaggerSFX,
			ground_strong: Crow_GroundStrongSFX,
		},
		
		primo: {
			hurt: function(){game_sound_play(r([snd_hit_strongfist, Primo_Hurt_2, Primo_Hurt_1]))},
			knockout: [Primo_Adios,Primo_Adios_2],
			taunt: r([Primo_ulose, Primo_tease, Primo_ShowGoesOn]),
			ground_weak: r([Fist_Vfx, snd_hit_wind]),
			air_special: Primo_PRIMO,
			air_strong: Primo_StrongAir_Sfx, //plays on hitting ground
		},
		
		mortis: {
			hurt: function(){game_sound_play(r([Mortisfiend, Mortisnooooo, snd_hit_strong2]))},
			knockout: [GloomandDoom,HowDareYou],
			taunt: r([MortisSing, Mortis_Wounded, Mortis_Laugh]),
			shovel: ShovelSlash,
			ground_special: Mortis_Laugh,
			ground_strong: DashandDestroy,		
		},
		
		nita: {
			hurt: function(){game_sound_play(r([Nita_Hurt_1, Nita_Hurt_2, snd_hit_strong2]))},
			knockout: [Nita_Perish,Nita_Perish],
			taunt: r([Nita_laugh, Nita_Yell]),
			air_special: Bruce_Growl,
			air_strong: Nita_Yeah,
			ground_special: Nita_bear,
			ground_strong: Nita_Strong,
			ground_weak: r([Nita_Yell, snd_hit_wind]),
		},
		
		leon: {
			hurt: function(){game_sound_play(r([Leon_Hurt_1, Leon_Hurt_2, Leon_Hurt_3]))},
			knockout: [Leon_NITA,Leon_Notfair],
			taunt: r([Leon_Watchthis, Leon_Lead, Leon_hahahaha]),
			air_special: r([Leon_sneakytime,Leon_Invisibility]),
			ground_special: Leon_woohoo,
		},
		
		darryl: {
			hurt: function(){game_sound_play(r([Darryl_BlastYe, snd_hit_strongfist, snd_hit_strong2]))},
			knockout: [Darryl_BiscutEatr,Darryl_Crabsticks],
			taunt: r([Darryl_Whistle1, Darryl_Whistle2, Darryl_Whistle3]),
			ground_special: r([Darryl_Roll1, Darryl_Roll3, Darryl_Roll5]),
			air_special: r([Darryl_Roll2, Darryl_Roll4, Darryl_Roll6]),
		},
		
		poco: {
			hurt: function(){game_sound_play(r([Poco_NotCool, Poco_Woah, snd_hit_strong2]))},
			knockout: [Bone2Pick,BrokenGuitar],
			change: Serenade,
			ground_strong: Poco_MusicalMayhem,
			air_special_capo: r([Poco_SweetSounds,snd_hit_wind]),
			air_special_presto: r([Poco_PowerCord,snd_hit_wind]),
		},
		
		sirius: {
			hurt: function(){game_sound_play(r([Sirius_NotYourAct, Sirius_PayForThat, snd_hit_strong2, snd_hit_strong2, snd_hit_strong2]))},
			knockout: [Sirius_Inevitable,Sirius_Mortal],
			taunt: r([Sirius_BossBattle, Sirius_Baby]),
		},
		
		
		
	}
	
	return _voiceline;

}

function r(voiceArray) {
	return array_shuffle(voiceArray)[0];
}	