set(APPFRAMEWORK_SRC
	AppSystemGroup.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
)

if (WIN32)
	list(APPEND APPFRAMEWORK_SRC
		VguiMatSysApp.cpp
		matsysapp.cpp
		WinApp.cpp
	)
else()
	list(APPEND APPFRAMEWORK_SRC
		posixapp.cpp
	)
endif()

add_library(appframework ${APPFRAMEWORK_SRC})