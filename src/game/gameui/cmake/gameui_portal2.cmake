set_game_path(portal2)

add_library(gameui_portal2 SHARED
	${GAMEUI_BASE_SRC}
	portal2/portal2basepanel.cpp
	portal2/portal2matchmakingdialog.cpp
	portal2/portal2matchmakinglobby.cpp
)

target_compile_definitions(gameui_portal2 PUBLIC
	PORTAL2
	PORTAL
)

target_include_directories(gameui_portal2 PUBLIC portal2)

set_gameui_name(gameui_portal2)