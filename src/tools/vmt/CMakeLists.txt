add_library(vmt SHARED
	vmtdoc.cpp
	vmttool.cpp
	${ENGINE_INCLUDE_DIR}/movieobjects/movieobjects.cpp
	${TOOLS_BASE_SRC}
)