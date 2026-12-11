include_directories(.)
add_compile_definitions(
	GAMEUI_EXPORTS
	VERSION_SAFE_STEAM_API_INTERFACES
)

# Base GameUI code
include(cmake/gameui_base.cmake)

# Half-Life 2: Episodes
if (BUILD_GAME_EPISODIC)
include(cmake/gameui_episodic.cmake)
endif()

# Team Fortress 2
if (BUILD_GAME_TF)
include(cmake/gameui_tf.cmake)
endif()

# Infested
if (BUILD_GAME_INFESTED)
include(cmake/gameui_infested.cmake)
endif()

# Alien Swarm (NOT USED)
if (BUILD_GAME_SWARM)
include(cmake/gameui_swarm.cmake)
endif()

# Portal 2
if (BUILD_GAME_PORTAL2)
include(cmake/gameui_portal2.cmake)
endif()

# Dota 2
if (BUILD_GAME_DOTA)
include(cmake/gameui_dota.cmake)
endif()