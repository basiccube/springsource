set_game_path(tf)

add_library(gameui_tf SHARED
	${GAMEUI_BASE_SRC}
	tf/tfbasepanel.cpp
)

target_compile_definitions(gameui_tf PUBLIC
	TF_CLIENT_DLL
	USES_PERSISTENT_ITEMS
	DEMOPOLISH_ENABLED
)

target_include_directories(gameui_tf PUBLIC tf)

set_gameui_name(gameui_tf)