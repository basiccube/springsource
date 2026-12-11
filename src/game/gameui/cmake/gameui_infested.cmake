set_game_path(infested)

add_library(gameui_infested SHARED ${GAMEUI_BASE_SRC})

target_compile_definitions(gameui_infested PUBLIC
	INFESTED_DLL
	INFESTED_PARTICLES
	USES_PERSISTENT_ITEMS
)

target_include_directories(gameui_infested PUBLIC infested)

set_gameui_name(gameui_infested)