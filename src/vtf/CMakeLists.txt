add_compile_definitions(fopen=dont_use_fopen)

if (WIN32)
	include_directories(${ENGINE_THIRDPARTY_DIR}/dxsdk/include)
endif()

set(VTF_SRC
	convert_x360.cpp
	vtf.cpp
)

if (WIN32)
	list(APPEND VTF_SRC
		s3tc_decode.cpp
	)
endif()

add_library(vtf ${VTF_SRC})