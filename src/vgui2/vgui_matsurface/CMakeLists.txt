add_compile_definitions(
	VGUIMATSURFACE_DLL_EXPORT
	GAMEUI_EXPORTS
	DONT_PROTECT_FILEIO_FUNCTIONS
	PROTECTED_THINGS_ENABLE
	BENCHMARK
	fopen=dont_use_fopen
)

set(VGUI_MATSURFACE_SRC
	Clip2D.cpp
	Cursor.cpp
	Input.cpp
	MatSystemSurface.cpp
	${VGUI_SRC_DIR}/vgui_key_translation.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND VGUI_MATSURFACE_SRC
		memorybitmap.cpp
		${VGUI_SRC_DIR}/htmlwindow.cpp
	)
endif()

add_library(vguimatsurface SHARED ${VGUI_MATSURFACE_SRC})

target_link_libraries(vguimatsurface
	bitmap
	mathlib
	tier2
	tier3
	dmxloader
	vgui_controls
	vgui_surfacelib
)