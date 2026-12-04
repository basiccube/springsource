include_directories(
	${ENGINE_THIRDPARTY_DIR}/libbinkdec/include
	${ENGINE_THIRDPARTY_DIR}/dxsdk/include
)

set(AVI_SRC
	bink.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND AVI_SRC
		avi.cpp
	)
endif()

add_library(valve_avi SHARED ${AVI_SRC})

target_link_libraries(valve_avi
	libbinkdec
	tier3
	tier2
)

if (WIN32)
	target_link_libraries(valve_avi vfw32 winmm)
endif()