add_compile_definitions(captioncompiler)
include_directories(${ENGINE_SRC_DIR}/game/shared)

add_executable(captioncompiler
	captioncompiler.cpp
	${ENGINE_SRC_DIR}/common/compiledcaptionswap.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_INCLUDE_DIR}/stringregistry.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(captioncompiler
	appframework
	mathlib
	tier3
	tier2
)