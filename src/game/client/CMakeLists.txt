include_directories(.)
include_directories(game_controls)
include_directories(${SHARED_DIR})

# Base client code
include(cmake/client_base.cmake)

# Base economy code
include(cmake/client_econ_base.cmake)

# Portal base code
include(cmake/client_portal_base.cmake)

# Portal 2
if (BUILD_GAME_PORTAL2)
include(cmake/client_portal2.cmake)
endif()