include_directories(${ENGINE_SRC_DIR}/game/shared)
include_directories(${ENGINE_UTILS_INCLUDE_DIR})

add_library(choreoobjects
	${ENGINE_SRC_DIR}/game/shared/choreoactor.cpp
	${ENGINE_SRC_DIR}/game/shared/choreochannel.cpp
	${ENGINE_SRC_DIR}/game/shared/choreoevent.cpp
	${ENGINE_SRC_DIR}/game/shared/choreoscene.cpp
	${ENGINE_SRC_DIR}/game/shared/sceneimage.cpp
)

target_link_libraries(choreoobjects lzma)