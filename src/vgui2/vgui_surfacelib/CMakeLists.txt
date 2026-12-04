set(VGUI_SURFACELIB_SRC
	BitmapFont.cpp
	FontAmalgam.cpp
	FontManager.cpp
	FontEffects.cpp
	fonttexturecache.cpp
	texturedictionary.cpp
)

if (WIN32)
	list(APPEND VGUI_SURFACELIB_SRC
		Win32Font.cpp
	)
else()
	list(APPEND VGUI_SURFACELIB_SRC
		linuxfont.cpp
	)
endif()

add_library(vgui_surfacelib ${VGUI_SURFACELIB_SRC})