add_compile_definitions(
	NO_STRING_T
	VECTOR
	PROTECTED_THINGS_ENABLE
	VERSION_SAFE_STEAM_API_INTERFACES
	NO_STEAM_GAMECOORDINATOR
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
)

link_libraries(
	steam_api
	mathlib
	tier3
	tier2
)

# Base library
set(MATCHMAKING_BASE_SRC
	matchmakingqos.cpp
	mm_events.cpp
	mm_extensions.cpp
	mm_framework.cpp
	mm_netmsgcontroller.cpp
	mm_voice.cpp
	
	# Sessions
	mm_netmgr.cpp
	
	# Platform - Steam
	steam_apihook.cpp
	steam_datacenterjobs.cpp
	steam_lobbyapi.cpp
	
	# Platform - Xbox 360
	x360_lobbyapi.cpp
	x360_netmgr.cpp
	x360_xlsp_cmd.cpp
	
	# Systems
	datacenter.cpp
	mm_dlc.cpp
	matchsystem.cpp
	playermanager.cpp
	servermanager.cpp
	
	# Utils
	extkeyvalues.cpp
	
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	main.cpp
)

set(MATCHMAKING_BASE_CLIENT_SRC
	${MATCHMAKING_BASE_SRC}
	mm_session.cpp
	
	# Sessions
	ds_searcher.cpp
	match_searcher.cpp
	mm_session_offline_custom.cpp
	mm_session_online_client.cpp
	mm_session_online_host.cpp
	mm_session_online_search.cpp
	mm_session_online_teamsearch.cpp
	sys_session.cpp
	
	# Systems
	leaderboards.cpp
	player.cpp
	searchmanager.cpp
)

add_library(matchmaking_base ${MATCHMAKING_BASE_CLIENT_SRC})
target_compile_definitions(matchmaking_base PUBLIC MATCHMAKING_DLL)

add_library(matchmaking_base_ds ${MATCHMAKING_BASE_SRC})
target_compile_definitions(matchmaking_base_ds PUBLIC MATCHMAKING_DS_DLL SWDS)