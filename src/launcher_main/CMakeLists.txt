set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH})

if (WIN32)
	add_link_options(
		/LARGEADDRESSAWARE
		/FIXED:NO
	)
endif()

set(LAUNCHER_SRC main.cpp)

if (WIN32)
	list(APPEND LAUNCHER_SRC
		launcher_main.rc
	)
endif()

add_executable(launcher_main ${LAUNCHER_SRC})
set_exe_entry(launcher_main)

set(LAUNCHER_NAME "portal2")
if (OS_WIN64)
	string(APPEND LAUNCHER_NAME "_win64")
endif()

set_target_properties(launcher_main PROPERTIES OUTPUT_NAME ${LAUNCHER_NAME})