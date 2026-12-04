include_directories(${ENGINE_INCLUDE_DIR}/meshutils)

add_library(meshutils
	atlas.cpp
	clipmesh.cpp
	convexhull.cpp
	mesh.cpp
	simplify.cpp
	vertexops.cpp
	uvparam.cpp
	${ENGINE_INCLUDE_DIR}/interpolatortypes.cpp
)