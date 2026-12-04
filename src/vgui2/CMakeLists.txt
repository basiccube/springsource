set(VGUI_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/vgui_lib)

# vgui stuff
add_subdirectory(vgui_surfacelib)
add_subdirectory(vgui_lib)
add_subdirectory(vgui_controls)
add_subdirectory(vgui_matsurface)

add_subdirectory(vlocalize)
add_subdirectory(matsys_controls)
add_subdirectory(game_controls)
add_subdirectory(dme_controls)