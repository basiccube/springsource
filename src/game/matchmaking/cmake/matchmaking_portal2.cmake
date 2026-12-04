set_game_path(portal2)

set(MATCHMAKING_PORTAL2_SRC
	portal2/mm_title.cpp
	portal2/mm_title_gamesettingsmgr.cpp
	portal2/mm_title_main.cpp
	portal2/mm_title_richpresence.cpp
	portal2/mm_title_titledata.cpp
)

add_library(matchmaking_portal2 SHARED ${MATCHMAKING_PORTAL2_SRC})
target_compile_definitions(matchmaking_portal2 PUBLIC MATCHMAKING_DLL)
target_include_directories(matchmaking_portal2 PUBLIC ${ENGINE_SRC_DIR}/common/xlast_portal2)
target_link_libraries(matchmaking_portal2 matchmaking_base)

add_library(matchmaking_portal2_ds SHARED ${MATCHMAKING_PORTAL2_SRC})
target_compile_definitions(matchmaking_portal2_ds PUBLIC MATCHMAKING_DS_DLL SWDS)
target_include_directories(matchmaking_portal2_ds PUBLIC ${ENGINE_SRC_DIR}/common/xlast_portal2)
target_link_libraries(matchmaking_portal2_ds matchmaking_base_ds)

set_matchmaking_name(matchmaking_portal2)
set_matchmaking_ds_name(matchmaking_portal2_ds)