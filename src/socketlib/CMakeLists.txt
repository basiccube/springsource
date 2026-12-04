add_library(socketlib
	socketlib.cpp
)

if (WIN32)
	target_link_libraries(socketlib ws2_32)
endif()