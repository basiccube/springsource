add_compile_definitions(DONT_PROTECT_FILEIO_FUNCTIONS)

set(VGUI2_SRC
	Bitmap.cpp
	Border.cpp
	ScalableImageBorder.cpp
	ImageBorder.cpp
	fileimage.cpp
	InputWin32.cpp
	MemoryBitmap.cpp
	MessageListener.cpp
	Scheme.cpp
	vgui.cpp
	vgui_internal.cpp
	vgui_key_translation.cpp
	VPanel.cpp
	VPanelWrapper.cpp
	keyrepeat.cpp
	${ENGINE_INCLUDE_DIR}/UnicodeFileHelpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND VGUI2_SRC
		htmlwindow.cpp
		Surface.cpp
		System.cpp
	)
else()
	list(APPEND VGUI2_SRC
		system_posix.cpp
	)
endif()

add_library(vgui2 SHARED ${VGUI2_SRC})

target_link_libraries(vgui2
	vgui_surfacelib
	tier3
	tier2
)

if (WIN32)
	target_link_libraries(vgui2
		imm32
		shlwapi
		winmm
	)
endif()