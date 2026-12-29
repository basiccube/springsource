# Portal 2
set_game_path(portal2)

set(CLIENT_PORTAL2_DEFINES
	${CLIENT_PORTAL_BASE_DEFINES}
	${CLIENT_ECON_BASE_DEFINES}
	PORTAL2
	PORTAL2_PUZZLEMAKER
	GAMEUI_EMBEDDED
	GAMEUI_EXPORTS
)

set(CLIENT_PORTAL2_INCLUDES
	${CLIENT_PORTAL_BASE_INCLUDES}
	${CLIENT_ECON_BASE_INCLUDES}
	${SHARED_DIR}/episodic
	${SHARED_DIR}/portal2
	${ENGINE_INCLUDE_DIR}/meshutils
	portal2
	portal2/gameui
)

set(CLIENT_PORTAL2_LIBRARIES
	${CLIENT_ECON_BASE_LIBRARIES}
	blobulator
	puzzlemaker_lib
	meshutils
	vpklib
)

set(CLIENT_PORTAL2_BASE_SRC ${CLIENT_PORTAL_BASE_SRC})
list(REMOVE_ITEM CLIENT_PORTAL2_BASE_SRC
	${SHARED_DIR}/weapon_parse_default.cpp
	geiger.cpp
	hud_animationinfo.cpp
	hud_basetimer.cpp
	hud_bitmapnumericdisplay.cpp
	hl2/hud_filmdemo.cpp
	hl2/hud_hdrdemo.cpp
	hud_hintdisplay.cpp
	hud_numericdisplay.cpp
	hud_vehicle.cpp
	c_mod_lesson_stubs.cpp
)

set(CLIENT_PORTAL2_PAINT_SRC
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
	
	# Client
	portal2/c_paint_sprayer.cpp
	portal2/c_trigger_paint_cleanser.cpp
	portal2/c_weapon_paintgun.cpp
	portal2/c_paint_messages.cpp
	portal2/c_paint_input.cpp
	portal2/c_prop_paint_bomb.cpp
	portal2/c_paintblob_render.cpp
	portal2/c_paintblob.cpp
	portal2/c_paint_stream.cpp
	portal2/paint_hud_paint_ammo.cpp
	
	# Paint HUD
	portal2/paint_hud_paint_icon.cpp
	portal2/paint_hud_paint_gun_powers_indicator.cpp
	portal2/paint_hud_paint_indicator.cpp
	portal2/paint_hud_swap_guns_indicator.cpp
)

set(CLIENT_PORTAL2_LEADERBOARD_SRC
	portal2/portal2_leaderboard.cpp
	portal2/portal2_leaderboard_manager.cpp
	${SHARED_DIR}/portal2/portal2_leaderboard_bucketizer.cpp
)

set(CLIENT_PORTAL2_WORKSHOP_SRC
	${SHARED_DIR}/ugc_request_manager.cpp
	${SHARED_DIR}/ugc_utils.cpp
	${SHARED_DIR}/ugc_file_info_manager.cpp
	${SHARED_DIR}/ugc_workshop_manager.cpp
)

set(CLIENT_PORTAL2_ECON_SRC
	portal2/portal2_econ_ui.cpp
	portal2/portal2_playermodelpanel.cpp
	portal2/portal2_store_preview_item.cpp
	portal2/portal2_item_selection_panel.cpp
	${SHARED_DIR}/portal2/portal2_item_inventory.cpp
	${SHARED_DIR}/portal2/portal2_item_schema.cpp
	${SHARED_DIR}/portal2/portal2_item_system.cpp
)

set(CLIENT_PORTAL2_VGUI_SRC
	portal2/vgui/portalclientscoreboard.cpp
	portal2/vgui/surveypanel.cpp
	portal2/vgui/splinegraphpanel.cpp
	portal2/vgui/vgui_indicator_panel.cpp
	portal2/vgui/vgui_level_placard.cpp
	portal2/vgui/vgui_base_progress_screen.cpp
	portal2/vgui/vgui_mp_lobby_screen.cpp
	portal2/vgui/vgui_mp_credits_screen.cpp
	portal2/vgui/vgui_sp_progress_screen.cpp
	portal2/vgui/vgui_mp_progress_screen.cpp
	portal2/vgui/portal_leaderboard_graph_panel.cpp
)

set(CLIENT_PORTAL2_GAMEUI_SRC
	# Base GameUI
	portal2/gameui/backgroundmenubutton.cpp
	portal2/gameui/basesavegamedialog.cpp
	portal2/gameui/bitmapimagepanel.cpp
	portal2/gameui/commandcheckbutton.cpp
	portal2/gameui/contentcontroldialog.cpp
	portal2/gameui/createmultiplayergamebotpage.cpp
	portal2/gameui/createmultiplayergamedialog.cpp
	portal2/gameui/createmultiplayergamegameplaypage.cpp
	portal2/gameui/createmultiplayergameserverpage.cpp
	portal2/gameui/customtabexplanationdialog.cpp
	portal2/gameui/cvarnegatecheckbutton.cpp
	portal2/gameui/cvarslider.cpp
	portal2/gameui/cvartextentry.cpp
	portal2/gameui/cvartogglecheckbutton.cpp
	portal2/gameui/gameconsole.cpp
	portal2/gameui/gameconsoledialog.cpp
	portal2/gameui/gameui_interface.cpp
	portal2/gameui/gameui_util.cpp
	portal2/gameui/keytogglecheckbutton.cpp
	portal2/gameui/labeledcommandcombobox.cpp
	portal2/gameui/loadingdialog.cpp
	portal2/gameui/loadingtippanel.cpp
	portal2/gameui/logofile.cpp
	portal2/gameui/modinfo.cpp
	portal2/gameui/mousemessageforwardingpanel.cpp
	portal2/gameui/multiplayeradvanceddialog.cpp
	portal2/gameui/optionsdialog.cpp
	portal2/gameui/optionssubaudio.cpp
	portal2/gameui/optionssubdifficulty.cpp
	portal2/gameui/optionssubgame.cpp
	portal2/gameui/optionssubkeyboard.cpp
	portal2/gameui/optionssubmouse.cpp
	portal2/gameui/optionssubmultiplayer.cpp
	portal2/gameui/optionssubportal.cpp
	portal2/gameui/optionssubvideo.cpp
	portal2/gameui/optionssubvoice.cpp
	portal2/gameui/panellistpanel.cpp
	portal2/gameui/playerlistdialog.cpp
	portal2/gameui/rungameengine.cpp
	portal2/gameui/scriptobject.cpp
	portal2/gameui/sys_utils.cpp
	portal2/gameui/textentrybox.cpp
	portal2/gameui/urlbutton.cpp
	portal2/gameui/vcontrolslistpanel.cpp
	portal2/gameui/vguisystemmoduleloader.cpp
	
	# Portal 2 GameUI
	portal2/gameui/portal2/basemodframe.cpp
	portal2/gameui/portal2/basemodpanel.cpp
	portal2/gameui/portal2/gamemodes.cpp
	portal2/gameui/portal2/steamcloudsync.cpp
	portal2/gameui/portal2/uiavatarimage.cpp
	portal2/gameui/portal2/uigamedata.cpp
	portal2/gameui/portal2/uigamedata_invite.cpp
	portal2/gameui/portal2/uigamedata_storage.cpp
	portal2/gameui/portal2/vachievements.cpp
	portal2/gameui/portal2/vattractscreen.cpp
	portal2/gameui/portal2/vaudio.cpp
	portal2/gameui/portal2/vaudiovideo.cpp
	portal2/gameui/portal2/vcontrolleroptions.cpp
	portal2/gameui/portal2/vcontrolleroptionsbuttons.cpp
	portal2/gameui/portal2/vcontrolleroptionssticks.cpp
	portal2/gameui/portal2/vdropdownmenu.cpp
	portal2/gameui/portal2/vendingsplitscreen.cpp
	portal2/gameui/portal2/vflyoutmenu.cpp
	portal2/gameui/portal2/vfooterpanel.cpp
	portal2/gameui/portal2/vfoundgames.cpp
	portal2/gameui/portal2/vfoundgroupgames.cpp
	portal2/gameui/portal2/vfoundpublicgames.cpp
	portal2/gameui/portal2/vgamelobby.cpp
	portal2/gameui/portal2/vgamelobbychat.cpp
	portal2/gameui/portal2/vgameoptions.cpp
	portal2/gameui/portal2/vgamesettings.cpp
	portal2/gameui/portal2/vgenericconfirmation.cpp
	portal2/gameui/portal2/vgenericpanellist.cpp
	portal2/gameui/portal2/vgenericwaitscreen.cpp
	portal2/gameui/portal2/vhybridbutton.cpp
	portal2/gameui/portal2/vdialoglistbutton.cpp
	portal2/gameui/portal2/vingamechapterselect.cpp
	portal2/gameui/portal2/vingamedifficultyselect.cpp
	portal2/gameui/portal2/vingamekickplayerlist.cpp
	portal2/gameui/portal2/vingamemainmenu.cpp
	portal2/gameui/portal2/vleaderboard.cpp
	portal2/gameui/portal2/vloadingprogress.cpp
	portal2/gameui/portal2/vmainmenu.cpp
	portal2/gameui/portal2/vmenubackground.cpp
	portal2/gameui/portal2/vmultiplayer.cpp
	portal2/gameui/portal2/vnewgamedialog.cpp
	portal2/gameui/portal2/vcoopmode.cpp
	portal2/gameui/portal2/vchallengemodedialog.cpp
	portal2/gameui/portal2/voptions.cpp
	portal2/gameui/portal2/voptionscloud.cpp
	portal2/gameui/portal2/vpasswordentry.cpp
	portal2/gameui/portal2/vpvplobby.cpp
	portal2/gameui/portal2/vquickjoin.cpp
	portal2/gameui/portal2/vquickjoingroups.cpp
	portal2/gameui/portal2/vsignindialog.cpp
	portal2/gameui/portal2/vslidercontrol.cpp
	portal2/gameui/portal2/vspinnercontrol.cpp
	portal2/gameui/portal2/vstartcoopgame.cpp
	portal2/gameui/portal2/vsingleplayer.cpp
	portal2/gameui/portal2/vsteamlinkdialog.cpp
	portal2/gameui/portal2/vtransitionscreen.cpp
	portal2/gameui/portal2/vvideo.cpp
	portal2/gameui/portal2/vvoteoptions.cpp
	portal2/gameui/portal2/vsaveloadgamedialog.cpp
	portal2/gameui/portal2/vmovieplayer.cpp
	portal2/gameui/portal2/transitionpanel.cpp
	portal2/gameui/portal2/vautosavenotice.cpp
	portal2/gameui/portal2/vfadeoutstartgame.cpp
	portal2/gameui/portal2/vadvancedvideo.cpp
	portal2/gameui/portal2/vkeybindings.cpp
	portal2/gameui/portal2/vsoundtest.cpp
	portal2/gameui/portal2/vpuzzlemaker.cpp
	portal2/gameui/portal2/vpuzzlemakermenu.cpp
	portal2/gameui/portal2/vpuzzlemakermychambers.cpp
	portal2/gameui/portal2/vpuzzlemakerexitconfirmation.cpp
	portal2/gameui/portal2/vpuzzlemakersavedialog.cpp
	portal2/gameui/portal2/vpuzzlemakercompiledialog.cpp
	portal2/gameui/portal2/vpuzzlemakerpublishprogress.cpp
	portal2/gameui/portal2/vpuzzlemakeruilistitem.cpp
	portal2/gameui/portal2/vplaytestuploadwait.cpp
	portal2/gameui/portal2/vportalleaderboardhud.cpp
	portal2/gameui/portal2/vportalleaderboard.cpp
	portal2/gameui/portal2/vcoopexitchoice.cpp
	portal2/gameui/portal2/vportalchallengestatspanel.cpp
	portal2/gameui/portal2/vextrasdialog.cpp
	portal2/gameui/portal2/vfadeouttoeconui.cpp
	portal2/gameui/portal2/vxboxlive.cpp
	portal2/gameui/portal2/vaddonassociation.cpp
	portal2/gameui/portal2/vaddons.cpp
	portal2/gameui/portal2/vcloud.cpp
	portal2/gameui/portal2/vcustomcampaigns.cpp
	portal2/gameui/portal2/vdownloadcampaign.cpp
	portal2/gameui/portal2/vdownloads.cpp
	portal2/gameui/portal2/vgetlegacydata.cpp
	portal2/gameui/portal2/vkeyboardmouse.cpp
	portal2/gameui/portal2/vcommunitymapdialog.cpp
	portal2/gameui/portal2/vquickplay.cpp
	portal2/gameui/portal2/vplaytestdemosdialog.cpp
	portal2/gameui/portal2/vratemapdialog.cpp
	portal2/gameui/portal2/vsteamcloudconfirmation.cpp
	
	${ENGINE_SRC_DIR}/common/language.cpp
)

set(CLIENT_PORTAL2_SRC
	${CLIENT_ECON_BASE_SRC}
	${CLIENT_PORTAL2_BASE_SRC}

	${SHARED_DIR}/predicted_viewmodel.cpp
	${SHARED_DIR}/cam_thirdperson.cpp
	${SHARED_DIR}/portal/portal_weapon_parse.cpp
	${SHARED_DIR}/portal/portal_gamerules.cpp
	${SHARED_DIR}/portal/portal_mp_gamerules.cpp
	
	portal2/c_baseprojectedentity.cpp
	portal2/c_baseprojector.cpp
	portal2/c_projected_entity_ambient_sound_proxy.cpp
	portal2/c_prop_weightedcube.cpp
	portal2/c_indicator_panel.cpp
	portal2/c_info_placement_helper.cpp
	portal2/c_item_photo.cpp
	portal2/c_npc_hover_turret.cpp
	portal2/c_npc_personality_core.cpp
	portal2/c_pointsurvey.cpp
	portal2/c_portal_playerlocaldata.cpp
	portal2/c_portal2_lesson.cpp
	portal2/c_projectedwallentity.cpp
	portal2/c_prop_floor_button.cpp
	portal2/c_prop_linked_portal_door.cpp
	portal2/c_trigger_catapult.cpp
	portal2/c_trigger_tractorbeam.cpp
	portal2/hud_coop_ping_indicator.cpp
	portal2/hud_indicator.cpp
	portal2/hud_multiplayerbasicinfo.cpp
	portal2/hud_taunt_earned.cpp
	portal2/hud_viewfinder.cpp
	portal2/hud_vs_score_panel.cpp
	portal2/hud_challenge_stats_panel.cpp
	portal2/hud_puzzlemaker_map_out_of_date.cpp
	portal2/hud_puzzlemaker_saving.cpp
	portal2/c_portal_race_checkpoint.cpp
	portal2/c_portal_pointpush.cpp
	portal2/c_env_portal_laser.cpp
	portal2/c_perfmonitor.cpp
	portal2/radialbutton.cpp
	portal2/c_fizzler_multiorigin_sound_player.cpp
	
	${SHARED_DIR}/portal/baseprojectedentity_shared.cpp
	${SHARED_DIR}/portal/projectedwallentity_shared.cpp
	${SHARED_DIR}/portal/trigger_tractorbeam_shared.cpp
	${SHARED_DIR}/portal2/portal_grabcontroller_shared.cpp
	${SHARED_DIR}/portal2/player_pickup.cpp
	${SHARED_DIR}/portal2/portal_pointpush_shared.cpp
	${SHARED_DIR}/portal2/trigger_catapult_shared.cpp
	${SHARED_DIR}/portal2/weapon_item_base_shared.cpp
	${SHARED_DIR}/portal2/weapon_promo_items_shared.cpp
	
	portal2/c_prop_rockettripwire.cpp
	portal2/radialmenu.cpp
	portal2/radialmenu_taunt.cpp
	portal2/polygonbutton.cpp
	portal2/c_level_placard_display.cpp
	portal2/c_mp_lobby_screen.cpp
	portal2/c_community_coop.cpp
	portal2/c_fizzler_effects.cpp
	portal2/c_prop_tractorbeam.cpp
	portal2/c_hitbox_damaged_entity.cpp
	portal2/c_portal_beam_helper.cpp
	portal2/c_portal_mp_stats.cpp
	portal2/c_info_portal_score.cpp
	
	${SHARED_DIR}/portal2/damage_database.cpp
	${SHARED_DIR}/portal2/hitbox_damaged_entity_shared.cpp
	${SHARED_DIR}/portal2/material_index_data_ops_proxy.cpp
	
	${CLIENT_PORTAL2_PAINT_SRC}
	${CLIENT_PORTAL2_LEADERBOARD_SRC}
	${CLIENT_PORTAL2_WORKSHOP_SRC}
	${CLIENT_PORTAL2_ECON_SRC}
	${CLIENT_PORTAL2_VGUI_SRC}
	${CLIENT_PORTAL2_GAMEUI_SRC}
)

add_library(client_portal2 SHARED ${CLIENT_PORTAL2_SRC})

target_compile_definitions(client_portal2 PUBLIC ${CLIENT_PORTAL2_DEFINES})
target_include_directories(client_portal2 PUBLIC ${CLIENT_PORTAL2_INCLUDES})
target_link_libraries(client_portal2 ${CLIENT_PORTAL2_LIBRARIES})

set_client_name(client_portal2)