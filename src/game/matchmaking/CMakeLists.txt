include_directories(
	${ENGINE_SRC_DIR}/common
	${ENGINE_SRC_DIR}/gcsdk
	${SHARED_DIR}
)

include(cmake/matchmaking_base.cmake)

# Generic
include(cmake/matchmaking_generic.cmake)

# Portal 2
if (BUILD_GAME_PORTAL2)
include(cmake/matchmaking_portal2.cmake)
endif()