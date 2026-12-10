include_directories(.)
add_compile_definitions(
	GAMEUI_EXPORTS
	VERSION_SAFE_STEAM_API_INTERFACES
)

# Base GameUI code
include(cmake/gameui_base.cmake)

# Portal 2
if (BUILD_GAME_PORTAL2)
include(cmake/gameui_portal2.cmake)
endif()