add_executable(vlocalize
	CreateTokenDialog.cpp
	LocalizationDialog.cpp
	main.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(vlocalize
	vgui_controls
	dmxloader
	mathlib
	tier3
	tier2
	appframework
)

set_exe_entry(vlocalize)