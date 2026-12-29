# Portal 2
set_game_path(portal2)

set(SERVER_PORTAL2_DEFINES
	${SERVER_PORTAL_BASE_DEFINES}
	${SERVER_ECON_BASE_DEFINES}
	PORTAL2
	PORTAL2_PUZZLEMAKER
)

set(SERVER_PORTAL2_INCLUDES
	${SERVER_PORTAL_BASE_INCLUDES}
	${SERVER_ECON_BASE_INCLUDES}
	${ENGINE_INCLUDE_DIR}/meshutils
	${SHARED_DIR}/episodic
	${SHARED_DIR}/portal2
	portal2
)

set(SERVER_PORTAL2_LIBRARIES
	blobulator
	meshutils
	gcsdk
	steam_api
)

set(SERVER_PORTAL2_BASE_SRC ${SERVER_PORTAL_BASE_SRC})
list(REMOVE_ITEM SERVER_PORTAL2_BASE_SRC
	player_pickup.cpp
)

set(SERVER_PORTAL2_WORKSHOP_SRC
	${SHARED_DIR}/ugc_request_manager.cpp
	${SHARED_DIR}/ugc_utils.cpp
	${SHARED_DIR}/ugc_file_info_manager.cpp
	${SHARED_DIR}/ugc_workshop_manager.cpp
)

set(SERVER_PORTAL2_ECONOMY_SRC
	${SHARED_DIR}/portal2/portal2_item_inventory.cpp
	${SHARED_DIR}/portal2/portal2_item_schema.cpp
	${SHARED_DIR}/portal2/portal2_item_system.cpp
)

set(SERVER_PORTAL2_PAINT_SRC
	# Shared
	${SHARED_DIR}/portal/paint_color_manager.cpp
	${SHARED_DIR}/portal/paint_power_user_interface.cpp
	${SHARED_DIR}/portal/paint_power_info.cpp
	${SHARED_DIR}/portal/stick_partner.cpp
	${SHARED_DIR}/portal/paint_blobs_shared.cpp
	${SHARED_DIR}/portal/paint_stream_manager.cpp
	${SHARED_DIR}/portal/paint_sprayer_shared.cpp
	${SHARED_DIR}/portal/paint_cleanser_manager.cpp
	${SHARED_DIR}/portal/weapon_paintgun_shared.cpp
	${SHARED_DIR}/portal/paint_stream_shared.cpp
	${SHARED_DIR}/portal2/paint_saverestore.cpp
	
	# Server
	portal2/paint_database.cpp
	portal2/paint_sprayer.cpp
	portal2/trigger_paint_cleanser.cpp
	portal2/weapon_paintgun.cpp
	portal2/paint_swap_guns.cpp
	portal2/item_paint_power_pickup.cpp
	portal2/prop_paint_bomb.cpp
	portal2/paint_bot_temp.cpp
	portal2/prop_physics_paintable.cpp
	portal2/cpaintblob.cpp
	portal2/paint_stream.cpp
	portal2/paint_sphere.cpp
)

set(SERVER_PORTAL2_SRC
	${SERVER_ECON_BASE_SRC}
	${SERVER_PORTAL2_BASE_SRC}

	${SHARED_DIR}/predicted_viewmodel.cpp
	portal/portal_client.cpp
	${SHARED_DIR}/portal/portal_gamerules.cpp
	${SHARED_DIR}/portal/portal_mp_gamerules.cpp
	
	# Portal 2
	portal2/baseprojectedentity.cpp
	portal2/baseprojector.cpp
	portal2/projected_entity_ambient_sound_proxy.cpp
	portal2/env_portal_laser.cpp
	portal2/func_placement_clip.cpp
	portal2/info_coop_spawn.cpp
	portal2/info_placement_helper.cpp
	portal2/info_player_ping_detector.cpp
	portal2/logic_timescale.cpp
	portal2/item_nugget.cpp
	portal2/npc_hover_turret.cpp
	portal2/point_laser_target.cpp
	portal2/point_futbol_shooter.cpp
	portal2/portal_playerlocaldata.cpp
	portal2/projectedwallentity.cpp
	portal2/prop_button.cpp
	portal2/prop_floor_button.cpp
	portal2/prop_linked_portal_door.cpp
	portal2/propglassfutbol.cpp
	portal2/propwallprojector.cpp
	portal2/prop_rockettripwire.cpp
	portal2/prop_weightedcube.cpp
	portal2/prop_personality_sphere.cpp
	portal2/func_portalled.cpp
	portal2/npc_personality_core.cpp
	portal2/prop_monster_box.cpp
	portal2/indicator_panel.cpp
	portal2/trigger_catapult.cpp
	portal2/trigger_playerteam.cpp
	portal2/trigger_ping_detector.cpp
	portal2/point_changelevel.cpp
	portal2/pointsurvey.cpp
	portal2/trigger_tractorbeam.cpp
	portal2/prop_tractorbeam.cpp
	portal2/rocketprojectile.cpp
	portal2/level_placard_display.cpp
	portal2/mp_lobby_screen.cpp
	portal2/portal_race_checkpoint.cpp
	portal2/prop_exploding_futbol.cpp
	portal2/portal_pointpush.cpp
	portal2/fizzler_effects.cpp
	portal2/npc_wheatley_boss.cpp
	portal2/portal_mp_stats.cpp
	portal2/fizzler_multiorigin_sound_player.cpp
	portal2/prop_hot_potato.cpp
	portal2/portal_ui_controller.cpp
	portal2/portal_procedural_generator.cpp
	portal2/challenge_mode_end_node.cpp
	portal2/portal2_research_data_tracker.cpp
	portal2/info_portal_score.cpp
	
	${SHARED_DIR}/portal2/hitbox_damaged_entity_shared.cpp
	${SHARED_DIR}/portal2/portal_grabcontroller_shared.cpp
	${SHARED_DIR}/portal2/player_pickup.cpp
	${SHARED_DIR}/portal2/portal_pointpush_shared.cpp
	${SHARED_DIR}/portal2/weapon_item_base_shared.cpp
	${SHARED_DIR}/portal2/weapon_promo_items_shared.cpp
	
	${SHARED_DIR}/portal/baseprojectedentity_shared.cpp
	${SHARED_DIR}/portal/projectedwallentity_shared.cpp
	${SHARED_DIR}/portal/trigger_tractorbeam_shared.cpp
	
	${SHARED_DIR}/portal2/damage_database.cpp
	${SHARED_DIR}/portal2/trigger_catapult_shared.cpp
	portal2/prop_testchamber_door.cpp
	${SHARED_DIR}/portal2/material_index_data_ops_proxy.cpp
	
	${SERVER_PORTAL2_PAINT_SRC}
	${SERVER_PORTAL2_WORKSHOP_SRC}
	${SERVER_PORTAL2_ECONOMY_SRC}
)

add_library(server_portal2 SHARED ${SERVER_PORTAL2_SRC})

target_compile_definitions(server_portal2 PUBLIC ${SERVER_PORTAL2_DEFINES})
target_include_directories(server_portal2 PUBLIC ${SERVER_PORTAL2_INCLUDES})
target_link_libraries(server_portal2 ${SERVER_PORTAL2_LIBRARIES})

set_server_name(server_portal2)
