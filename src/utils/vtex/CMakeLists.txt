add_compile_definitions(PROTECTED_THINGS_DISABLE)

# launcher
add_executable(vtex
	vtex_launcher.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(vtex mathlib tier2)

# library
add_compile_definitions(
	VTEX_DLL
	VTEX_DLL_EXPORTS
)

add_library(vtex_dll SHARED
	vtex.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_INCLUDE_DIR}/materialobjects/materialobjects.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(vtex_dll
	bitmap
	mathlib
	resourcefile
	datamodel
	dmserializers
	materialobjects
	vtf
	tier3
	tier2
)