# Portal base code

set(CLIENT_PORTAL_BASE_DEFINES
	PORTAL
)

set(CLIENT_PORTAL_BASE_INCLUDES
	hl2
	portal
	${SHARED_DIR}/hl2
	${SHARED_DIR}/multiplayer
	${SHARED_DIR}/portal
)

set(CLIENT_PORTAL_BASE_SRC
	${CLIENT_BASE_SRC}
	hud_chat.cpp
	c_team_objectiveresource.cpp
	
	# HL2 DLL
	episodic/flesh_internal_material_proxy.cpp
	${SHARED_DIR}/hl2/basehlcombatweapon_shared.cpp
	hl2/c_antlion_dust.cpp
	hl2/c_ar2_explosion.cpp
	hl2/c_barney.cpp
	hl2/c_basehlcombatweapon.cpp
	hl2/c_basehlplayer.cpp
	hl2/c_citadel_effects.cpp
	hl2/c_corpse.cpp
	hl2/c_func_tankmortar.cpp
	hl2/c_hl2_playerlocaldata.cpp
	hl2/c_info_teleporter_countdown.cpp
	hl2/c_plasma_beam_node.cpp
	hl2/c_prop_combine_ball.cpp
	hl2/c_script_intro.cpp
	${SHARED_DIR}/script_intro_shared.cpp
	hl2/c_weapon_stunstick.cpp
	${SHARED_DIR}/hl2/env_headcrabcanister_shared.cpp
	hl2/fx_bugbait.cpp
	hl2/fx_hl2_impacts.cpp
	hl2/fx_hl2_tracers.cpp
	${SHARED_DIR}/hl2/hl2_gamerules.cpp
	${SHARED_DIR}/hl2/hl_gamemovement.cpp
	hl2/hl_in_main.cpp
	hl2/hl_prediction.cpp
	hl2/vgui_rootpanel_hl2.cpp
	
	# Portal
	portal/c_env_lightraill_endpoint.cpp
	portal/c_env_portal_path_track.cpp
	portal/c_func_noportal_volume.cpp
	portal/c_func_portal_bumper.cpp
	portal/c_neurotoxin_countdown.cpp
	portal/c_npc_portal_turret_floor.cpp
	portal/c_npc_rocket_turret.cpp
	portal/c_portal_base2d.cpp
	portal/c_portal_gamestats.cpp
	portal/c_portal_player.cpp
	portal/c_portalghostrenderable.cpp
	portal/c_prop_energy_ball.cpp
	portal/c_prop_mirror.cpp
	portal/c_prop_portal.cpp
	portal/c_prop_portal_stats_display.cpp
	portal/c_trigger_portal_cleanser.cpp
	portal/clientmode_portal.cpp
	portal/fx_portal.cpp
	portal/hud_quickinfo.cpp
	portal/materialproxy_portal_pickalphamask.cpp
	portal/materialproxy_portalstatic.cpp
	${SHARED_DIR}/multiplayer/multiplayer_animstate.cpp
	${SHARED_DIR}/portal/portal_base2d_shared.cpp
	${SHARED_DIR}/portal/portal_collideable_enumerator.cpp
	portal/portal_credits.cpp
	portal/portal_dynamicmeshrenderingutils.cpp
	${SHARED_DIR}/portal/portal_gamemovement.cpp
	${SHARED_DIR}/portal/portal_gamestats_shared.cpp
	portal/portal_hud_crosshair.cpp
	${SHARED_DIR}/portal/portal_placement.cpp
	${SHARED_DIR}/portal/portal_player_shared.cpp
	${SHARED_DIR}/portal/portal_playeranimstate.cpp
	portal/portal_render_targets.cpp
	${SHARED_DIR}/portal/portal_shareddefs.cpp
	${SHARED_DIR}/portal/portal_usermessages.cpp
	${SHARED_DIR}/portal/portal_util_shared.cpp
	${SHARED_DIR}/portal/prop_portal_shared.cpp
	${SHARED_DIR}/portal/portalsimulation.cpp
	${SHARED_DIR}/portal/staticcollisionpolyhedroncache.cpp
	portal/portalrender.cpp
	portal/portalrenderable_flatbasic.cpp
	portal/vgui_portal_stats_display_screen.cpp
	portal/vgui_neurotoxin_countdown_screen.cpp
	
	# Weapons
	portal/c_weapon_physcannon.cpp
	portal/c_weapon_portalgun.cpp
	portal/c_weapon_stubs_portal.cpp
	${SHARED_DIR}/portal/weapon_portalbase.cpp
	${SHARED_DIR}/portal/weapon_portalbasecombatweapon.cpp
	${SHARED_DIR}/portal/weapon_portalgun_shared.cpp
)