add_compile_definitions(
	BSPPACK_EXPORTS
	WIN_ERROR
	_USRDLL
)

set(BSPPACK_SRC
	bsppack.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/datalinker.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_OVERRIDE}
)

if (NOT WIN32)
	list(APPEND BSPPACK_SRC
		${ENGINE_SRC_DIR}/filesystem/linux_support.cpp
	)
endif()

add_library(bsppack SHARED ${BSPPACK_SRC})
target_link_libraries(bsppack
	lzma
	mathlib
	tier2
)