include_directories(${ENGINE_INCLUDE_DIR}/togl/glad)

set(GLAD_SRC
	gl.c
)

add_library(glad ${GLAD_SRC})