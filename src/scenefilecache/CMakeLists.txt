add_compile_definitions(PROTECTED_THINGS_ENABLE)

include_directories(${ENGINE_SRC_DIR}/game/shared)

add_library(scenefilecache SHARED
	SceneFileCache.cpp
	${ENGINE_OVERRIDE}
)