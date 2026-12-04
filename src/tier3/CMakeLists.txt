include_directories(${ENGINE_INCLUDE_DIR}/tier3)

add_library(tier3
	tier3.cpp
	mdlutils.cpp
	choreoutils.cpp
	scenetokenprocessor.cpp
	studiohdrstub.cpp
)