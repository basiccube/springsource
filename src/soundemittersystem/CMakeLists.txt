add_compile_definitions(
	SOUNDEMITTERSYSTEM_EXPORTS
	PROTECTED_THINGS_ENABLE
)

include_directories(.)
include_directories(${ENGINE_SRC_DIR}/game/shared)

add_library(soundemittersystem SHARED
	soundemittersystembase.cpp
	${ENGINE_INCLUDE_DIR}/SoundParametersInternal.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(soundemittersystem tier2)