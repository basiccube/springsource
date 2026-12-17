set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH})

set(MATCHMAKING_GENERIC_SRC
	generic/mm_title.cpp
	generic/mm_title_gamesettingsmgr.cpp
	generic/mm_title_main.cpp
	generic/mm_title_richpresence.cpp
	generic/mm_title_titledata.cpp
)

add_library(matchmaking_generic SHARED ${MATCHMAKING_GENERIC_SRC})
target_compile_definitions(matchmaking_generic PUBLIC MATCHMAKING_DLL)
target_link_libraries(matchmaking_generic matchmaking_base)

add_library(matchmaking_generic_ds SHARED ${MATCHMAKING_GENERIC_SRC})
target_compile_definitions(matchmaking_generic_ds PUBLIC MATCHMAKING_DS_DLL SWDS)
target_link_libraries(matchmaking_generic_ds matchmaking_base_ds)

set_matchmaking_name(matchmaking_generic)
set_matchmaking_ds_name(matchmaking_generic_ds)