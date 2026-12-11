set_game_path(dota)

add_library(gameui_dota SHARED
	${GAMEUI_BASE_SRC}
	dota/dotabasepanel.cpp
	dota/dotamatchmakingdialog.cpp
	dota/dotamatchmakinglobby.cpp
	dota/lobbychat.cpp
)

target_compile_definitions(gameui_dota PUBLIC
	DOTA_DLL
	DOTA_CLIENT_DLL
)

target_include_directories(gameui_dota PUBLIC dota)

set_gameui_name(gameui_dota)