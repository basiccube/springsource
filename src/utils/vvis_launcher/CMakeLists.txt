if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

add_executable(vvis
	vvis_launcher.cpp
	StdAfx.cpp
	${ENGINE_OVERRIDE}
)