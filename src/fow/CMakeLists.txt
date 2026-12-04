include_directories(${ENGINE_INCLUDE_DIR}/fow)
include_directories(${ENGINE_UTILS_INCLUDE_DIR})

add_library(fowlib
	fow.cpp
	fow_2dplane.cpp
	fow_horizontalslice.cpp
	fow_lineoccluder.cpp
	fow_radiusoccluder.cpp
	fow_trisoup.cpp
	fow_viewer.cpp
)