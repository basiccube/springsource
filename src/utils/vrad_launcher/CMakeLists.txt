if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

add_executable(vrad
	vrad_launcher.cpp
	StdAfx.cpp
)