include_directories(${ENGINE_INCLUDE_DIR}/game_controls)
include_directories(${ENGINE_SRC_DIR}/common/game_controls)

add_compile_definitions(GAMECONTROLS_LIB)

add_library(game_controls
	animdata.cpp
	dynamicrect.cpp
	gamegraphic.cpp
	gametext.cpp
	gamelayer.cpp
	gamerect.cpp
	gamestage.cpp
	gameuidefinition.cpp
	gameuidynamictextures.cpp
	gameuischeme.cpp
	gameuisystem.cpp
	gameuisystemmgr.cpp
	gameuisystemsurface.cpp
	graphicgroup.cpp
	hitarea.cpp
	inputgameui.cpp
	keyrepeat.cpp
	textdisplay.cpp
	typedlog.cpp
	uigeometry.cpp
	
	# Scripting Source
	gameuiscriptsystem.cpp
	gameuiscriptinterface.cpp
	gameuiscript.cpp
	graphicscriptinterface.cpp
)

target_link_libraries(game_controls vgui_surfacelib)
if (WIN32)
	target_link_libraries(game_controls imm32)
endif()