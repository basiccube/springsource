add_compile_definitions(DONT_PROTECT_FILEIO_FUNCTIONS)

add_executable(vbspinfo
	vbspinfo.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_INCLUDE_DIR}/scratchpad3d.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
)

target_link_libraries(vbspinfo mathlib tier2)