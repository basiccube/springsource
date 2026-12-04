add_compile_definitions(
	SHADER_DLL_EXPORT
	PROTECTED_THINGS_ENABLE
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
)

if (WIN32)
	add_compile_definitions(USE_ACTUAL_DX)
endif()

set(SHADERAPI_SRC
	cvballoctracker.cpp
	cmatrixstack.cpp
	ColorFormatDX8.cpp
	d3d_async.cpp
	HardwareConfig.cpp
	meshbase.cpp
	MeshDX8.cpp
	ShaderDeviceBase.cpp
	ShaderAPIBase.cpp
	ShaderAPIDX8.cpp
	ShaderDeviceDX8.cpp
	ShaderShadowDX8.cpp
	TextureDX8.cpp
	TransitionTable.cpp
	vertexdecl.cpp
	VertexShaderDX8.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND SHADERAPI_SRC
		Recording.cpp
		wmi.cpp
	)
else()
	list(APPEND SHADERAPI_SRC
		winutils.cpp
	)
endif()

add_library(shaderapidx9 SHARED ${SHADERAPI_SRC})

target_compile_definitions(shaderapidx9 PUBLIC SHADERAPIDX9)
target_include_directories(shaderapidx9 PUBLIC ${ENGINE_THIRDPARTY_DIR}/dxsdk/include)

target_link_libraries(shaderapidx9
	bitmap
	mathlib
	vtf
	videocfg
	bzip2
	tier2
)
target_link_directories(shaderapidx9 PUBLIC ${ENGINE_THIRDPARTY_DIR}/dxsdk/lib)

if (WIN32)
	target_link_libraries(shaderapidx9
		d3d9
		d3dx9
		nvapi
	)
endif()