add_compile_definitions(
	DEDICATED
	LAUNCHERONLY
)

include_directories(.)
include_directories(${ENGINE_SRC_DIR}/engine)

set(DEDICATED_SRC
	dedicated.rc
	filesystem.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_SRC_DIR}/common/netapi.cpp
	${ENGINE_SRC_DIR}/common/SteamAppStartup.cpp
	sys_common.cpp
	sys_ded.cpp
	sys_subproc.cpp
	
	# Console
	console/conproc.cpp
	console/textconsole.cpp
	
	# VGUI
	vgui/CreateMultiplayerGameServerPage.cpp
	vgui/MainPanel.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	vgui/vguihelpers.cpp
	
	# Filesystem
	${ENGINE_SRC_DIR}/filesystem/filetracker.cpp
	${ENGINE_SRC_DIR}/filesystem/basefilesystem.cpp
	${ENGINE_SRC_DIR}/filesystem/basefilesystemasync.cpp
	${ENGINE_SRC_DIR}/filesystem/filesystem_stdio.cpp
	${ENGINE_SRC_DIR}/filesystem/filesystem_steam.cpp
	${ENGINE_SRC_DIR}/filesystem/filesystemasync.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND DEDICATED_SRC
		sys_windows.cpp
		console/TextConsoleWin32.cpp
	)
else()
	list(APPEND DEDICATED_SRC
		sys_linux.cpp
		console/TextConsoleUnix.cpp
		${ENGINE_SRC_DIR}/filesystem/linux_support.cpp
	)
endif()

add_library(dedicated SHARED ${DEDICATED_SRC})
target_link_libraries(dedicated
	appframework
	dmxloader
	mathlib
	steam_api
	tier3
	tier2
	vpklib
	vgui_controls
)