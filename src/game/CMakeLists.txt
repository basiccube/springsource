macro(set_game_path ARG_GAMENAME)
	set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH}/${ARG_GAMENAME}/bin)
endmacro()

macro(set_server_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "server")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "server")
endmacro()

macro(set_client_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "client")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "client")
endmacro()

macro(set_gameui_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "gameui")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "gameui")
endmacro()

macro(set_matchmaking_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "matchmaking")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "matchmaking")
endmacro()

macro(set_matchmaking_ds_name ARG_TARGET)
	set_target_properties(${ARG_TARGET} PROPERTIES LIBRARY_OUTPUT_NAME "matchmaking_ds")
	set_target_properties(${ARG_TARGET} PROPERTIES RUNTIME_OUTPUT_NAME "matchmaking_ds")
endmacro()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH})
set(SHARED_DIR ${ENGINE_SRC_DIR}/game/shared)
set(CLIENT_DIR ${ENGINE_SRC_DIR}/game/client)
set(SERVER_DIR ${ENGINE_SRC_DIR}/game/server)

add_subdirectory(server)
add_subdirectory(client)
add_subdirectory(matchmaking)
add_subdirectory(puzzlemaker)

if (BUILD_GAMEUI)
add_subdirectory(gameui)
endif()