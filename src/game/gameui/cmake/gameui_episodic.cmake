set_game_path(episodic)

add_library(gameui_episodic SHARED
	${GAMEUI_BASE_SRC}
	episodic/episodicbasepanel.cpp
)

target_compile_definitions(gameui_episodic PUBLIC
	HL2_EPISODIC
	HL2_CLIENT_DLL
)

target_include_directories(gameui_episodic PUBLIC episodic)

set_gameui_name(gameui_episodic)