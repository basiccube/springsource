add_compile_definitions(
	LAUNCHERONLY
	AVI_VIDEO
	BINK_VIDEO
)

add_library(launcher SHARED
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	launcher.cpp
	reslistgenerator.cpp
)

target_link_libraries(launcher
	appframework
	steam_api
	tier3 
	tier2
)

if (WIN32)
	target_link_libraries(launcher dlfcn-win32)
endif()