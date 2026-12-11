set_game_path(swarm)

set(GAMEUI_SWARM_BASE_SRC
	loadingtippanel.cpp
	BackgroundMenuButton.cpp
	CvarToggleCheckButton.cpp
	GameConsole.cpp
	GameUI_Interface.cpp
	LogoFile.cpp
	ModInfo.cpp
	MouseMessageForwardingPanel.cpp
	msgbuffer.cpp
	netapi.cpp
	netapi.cpp
	${ENGINE_SRC_DIR}/common/GameUI/ObjectList.cpp
	PanelListPanel.cpp
	RunGameEngine.cpp
	ScriptObject.cpp
	Socket.cpp
	Sys_Utils.cpp
	TextEntryBox.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_OVERRIDE}
	VGuiSystemModuleLoader.cpp
	${ENGINE_SRC_DIR}/common/language.cpp
	gameui_util.cpp
)

set(GAMEUI_SWARM_CONTROLS_SRC
	BitmapImagePanel.cpp
	CommandCheckButton.cpp
	CvarNegateCheckButton.cpp
	CvarSlider.cpp
	CvarTextEntry.cpp
	KeyToggleCheckButton.cpp
	LabeledCommandComboBox.cpp
	URLButton.cpp
	vcontrolslistpanel.cpp
)

set(GAMEUI_SWARM_DIALOGS_SRC
	ContentControlDialog.cpp
	CustomTabExplanationDialog.cpp
	GameConsoleDialog.cpp
	LoadingDialog.cpp
	MultiplayerAdvancedDialog.cpp
	PlayerListDialog.cpp
	BaseSaveGameDialog.cpp
	CreateMultiplayerGameBotPage.cpp
	CreateMultiplayerGameDialog.cpp
	CreateMultiplayerGameGameplayPage.cpp
	CreateMultiplayerGameServerPage.cpp
)

set(GAMEUI_SWARM_OPTIONS_SRC
	OptionsDialog.cpp
	OptionsSubAudio.cpp
	OptionsSubDifficulty.cpp
	OptionsSubGame.cpp
	OptionsSubKeyboard.cpp
	OptionsSubMouse.cpp
	OptionsSubMultiplayer.cpp
	OptionsSubPortal.cpp
	OptionsSubVideo.cpp
	OptionsSubVoice.cpp
)

set(GAMEUI_SWARM_BASEMODUI_SRC
	swarm/gamemodes.cpp
	swarm/basemodpanel.cpp
	swarm/basemodframe.cpp
	swarm/UIGameData.cpp
	swarm/UIGameData_Invite.cpp
	swarm/UIGameData_Storage.cpp
	swarm/VAchievements.cpp
	swarm/VAttractScreen.cpp
	swarm/VAudio.cpp
	swarm/VAudioVideo.cpp
	swarm/VControllerOptions.cpp
	swarm/VControllerOptionsButtons.cpp
	swarm/VControllerOptionsSticks.cpp
	swarm/VDropDownMenu.cpp
	swarm/VFlyoutMenu.cpp
	swarm/VFooterPanel.cpp
	swarm/VFoundGames.cpp
	swarm/VFoundGroupGames.cpp
	swarm/vfoundpublicgames.cpp
	swarm/VGameLobby.cpp
	swarm/VGameLobbyChat.cpp
	swarm/VGameOptions.cpp
	swarm/VGameSettings.cpp
	swarm/VGenericConfirmation.cpp
	swarm/VGenericPanelList.cpp
	swarm/VGenericWaitScreen.cpp
	swarm/VHybridButton.cpp
	swarm/vingamechapterselect.cpp
	swarm/VInGameDifficultySelect.cpp
	swarm/VInGameMainMenu.cpp
	swarm/VInGameKickPlayerList.cpp
	swarm/VVoteOptions.cpp
	swarm/vleaderboard.cpp
	swarm/VLoadingProgress.cpp
	swarm/VMainMenu.cpp
	swarm/VMenuBackground.cpp
	swarm/VMultiplayer.cpp
	swarm/VOptions.cpp
	swarm/VPasswordEntry.cpp
	swarm/VQuickJoin.cpp
	swarm/VQuickJoinGroups.cpp
	swarm/VSignInDialog.cpp
	swarm/VSliderControl.cpp
	swarm/VSpinnerControl.cpp
	swarm/VTransitionScreen.cpp
	swarm/VVideo.cpp
)

if (WIN32)
	list(APPEND GAMEUI_SWARM_BASEMODUI_SRC
		swarm/UIAvatarImage.cpp
		swarm/vaddonassociation.cpp
		swarm/vaddons.cpp
		swarm/VCloud.cpp
		swarm/vcustomcampaigns.cpp
		swarm/vdownloadcampaign.cpp
		swarm/VDownloads.cpp
		swarm/vgetlegacydata.cpp
		swarm/VKeyboardMouse.cpp
		swarm/VSteamCloudConfirmation.cpp
	)
endif()

add_library(gameui_swarm SHARED
	${GAMEUI_SWARM_BASE_SRC}
	${GAMEUI_SWARM_CONTROLS_SRC}
	${GAMEUI_SWARM_DIALOGS_SRC}
	${GAMEUI_SWARM_OPTIONS_SRC}
	${GAMEUI_SWARM_BASEMODUI_SRC}
)

target_compile_definitions(gameui_swarm PUBLIC
	SWARM_DLL
	INFESTED_DLL
	INFESTED_PARTICLES
	GAMEUI_EXPORTS
	USES_PERSISTENT_ITEMS
	VERSION_SAFE_STEAM_API_INTERFACES
)

target_include_directories(gameui_swarm PUBLIC swarm)

set_gameui_name(gameui_swarm)