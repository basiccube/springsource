# steam_api stub
add_compile_definitions(STEAM_API_EXPORTS)

add_library(steam_api SHARED
	steam_api.cpp
	steam_gameserver.cpp
)