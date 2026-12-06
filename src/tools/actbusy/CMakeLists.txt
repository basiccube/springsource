add_library(actbusy SHARED
	actbusydoc.cpp
	actbusytool.cpp
	${ENGINE_INCLUDE_DIR}/movieobjects/movieobjects.cpp
	${TOOLS_BASE_SRC}
)