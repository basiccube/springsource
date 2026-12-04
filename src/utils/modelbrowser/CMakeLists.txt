add_executable(modelbrowser
	modelbrowser.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/interpolatortypes.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(modelbrowser
	appframework
	bonesetup
	dmxloader
	mathlib
	matsys_controls
	vgui_controls
	videocfg
	tier3
	tier2
)

set_exe_entry(modelbrowser)