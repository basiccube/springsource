set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_subdirectory(external/re2)
add_subdirectory(external/gsl)

set(SHADERCOMPILE_SRC
	cfgprocessor.cpp
	d3dxfxc.cpp
	shadercompile.cpp
	shaderparser.cpp
	utlbuffer.cpp
)

add_executable(shadercompile ${SHADERCOMPILE_SRC})

target_link_libraries(shadercompile PRIVATE
	re2::re2
	Microsoft.GSL::GSL
)

target_include_directories(shadercompile PRIVATE include)
