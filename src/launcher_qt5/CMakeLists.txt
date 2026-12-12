set_qt5_library()
include_directories(${ENGINE_UTILS_INCLUDE_DIR})

add_library(launcher_qt5 SHARED
	launcher_qt5.cpp
	${ENGINE_INCLUDE_DIR}/qt5_utils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(launcher_qt5
	Qt5Widgets
	Qt5Gui
	Qt5Core
	tier2
)