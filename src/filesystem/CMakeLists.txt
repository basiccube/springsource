add_compile_definitions(
	FILESYSTEM_STDIO_EXPORTS
	DONT_PROTECT_FILEIO_FUNCTIONS
	PROTECTED_THINGS_ENABLE
	_USE_32BIT_TIME_T
)

# filesystem_stdio
set(FILESYSTEM_STDIO_SRC
	basefilesystem.cpp
	basefilesystemasync.cpp
	filetracker.cpp
	filesystemasync.cpp
	filesystem_stdio.cpp
	${ENGINE_INCLUDE_DIR}/keyvaluescompiler.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	QueuedLoader.cpp
	${ENGINE_OVERRIDE}
)

if (NOT WIN32)
	list(APPEND FILESYSTEM_STDIO_SRC
		linux_support.cpp
	)
endif()

add_library(filesystem_stdio SHARED ${FILESYSTEM_STDIO_SRC})

target_link_libraries(filesystem_stdio
	vpklib
	tier2
)

# filesystem_steam
add_compile_definitions(FILESYSTEM_STEAM)

set(FILESYSTEM_STEAM_SRC
	basefilesystem.cpp
	basefilesystemasync.cpp
	filetracker.cpp
	filesystem_steam.cpp
	${ENGINE_INCLUDE_DIR}/keyvaluescompiler.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_OVERRIDE}
)

if (NOT WIN32)
	list(APPEND FILESYSTEM_STEAM_SRC
		linux_support.cpp
	)
endif()

add_library(filesystem_steam SHARED ${FILESYSTEM_STEAM_SRC})

target_link_libraries(filesystem_steam
	steam_api
	vpklib
	tier2
)