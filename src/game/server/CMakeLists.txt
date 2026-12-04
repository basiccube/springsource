include_directories(.)
include_directories(${SHARED_DIR})
include_directories(${ENGINE_UTILS_INCLUDE_DIR})

# Base server code
include(cmake/server_base.cmake)

# NextBot
include(cmake/server_nextbot.cmake)

# Base economy code
include(cmake/server_econ_base.cmake)

# Portal base code
include(cmake/server_portal_base.cmake)

# Portal 2
if (BUILD_GAME_PORTAL2)
include(cmake/server_portal2.cmake)
endif()