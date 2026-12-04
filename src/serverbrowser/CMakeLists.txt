add_compile_definitions(
	SERVERBROWSER_EXPORTS
	GAME_SRC
	VERSION_SAFE_STEAM_API_INTERFACES
)

if (NOT OS_WIN64)
	add_compile_definitions(_USE_32BIT_TIME_T)
endif()

add_library(serverbrowser SHARED
	BaseGamesPage.cpp
	blacklistedservers.cpp
	CustomGames.cpp
	DialogAddServer.cpp
	DialogGameInfo.cpp
	DialogServerPassword.cpp
	FavoriteGames.cpp
	FriendsGames.cpp
	HistoryGames.cpp
	InternetGames.cpp
	LanGames.cpp
	ModList.cpp
	ServerBrowser.cpp
	ServerBrowserDialog.cpp
	ServerContextMenu.cpp
	ServerListCompare.cpp
	SpectateGames.cpp
	VACBannedConnRefusedDialog.cpp
	quicklistpanel.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(serverbrowser
	steam_api
	mathlib
	dmxloader
	tier3
	tier2
	vgui_controls
)