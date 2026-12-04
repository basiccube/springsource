set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH})

if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

add_executable(srcds
	main.cpp
	dedicated_main.rc
	${ENGINE_SRC_DIR}/common/SteamAppStartup.cpp
)

set_exe_entry(srcds)