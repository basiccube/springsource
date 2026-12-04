add_compile_definitions(PROTECTED_THINGS_DISABLE)

if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

set(VVIS_SRC
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	flow.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	vvis.cpp
	WaterDist.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
)

if (WIN32)
	list(APPEND VVIS_SRC
		${ENGINE_UTILS_INCLUDE_DIR}/MySqlDatabase.cpp
		${ENGINE_INCLUDE_DIR}/ScratchPad3D.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/scratchpad_helpers.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	)
else()
	list(APPEND VVIS_SRC
		${ENGINE_SRC_DIR}/filesystem/linux_support.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads_posix.cpp
	)
endif()

add_library(vvis_dll SHARED ${VVIS_SRC})
target_link_libraries(vvis_dll mathlib tier2)