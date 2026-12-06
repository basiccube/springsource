set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH}/tools)
include_directories(${ENGINE_SRC_DIR}/game/shared)

add_subdirectory(toolutils)

link_libraries(
	bonesetup
	datamodel
	dme_controls
	dmserializers
	dmxloader
	mathlib
	matsys_controls
	movieobjects
	particles
	toolutils
	vgui_controls
	tier3
	tier2
)

set(TOOLS_BASE_SRC
	${ENGINE_INCLUDE_DIR}/interpolatortypes.cpp
	${ENGINE_INCLUDE_DIR}/registry.cpp
	${ENGINE_INCLUDE_DIR}/vgui_controls/vgui_controls.cpp
	${ENGINE_OVERRIDE}
)

add_subdirectory(actbusy)
add_subdirectory(commedit)
add_subdirectory(ifm)
add_subdirectory(pet)
add_subdirectory(vmt)