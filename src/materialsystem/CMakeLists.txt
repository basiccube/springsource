include_directories(.)
if (WIN32)
	include_directories(${ENGINE_THIRDPARTY_DIR}/dxsdk/include)
	link_directories(${ENGINE_THIRDPARTY_DIR}/dxsdk/lib)
endif()

add_subdirectory(shaderlib)
add_subdirectory(shaderapiempty)
add_subdirectory(shaderapidx9)
add_subdirectory(stdshaders)

add_compile_definitions(
	DEFINE_MATERIALSYSTEM_INTERFACE
	MATERIALSYSTEM_EXPORTS
	PROTECTED_THINGS_ENABLE
)

if (WIN32)
	add_compile_definitions(
		USE_ACTUAL_DX
		strncpy=use_Q_strncpy_instead
		_snprintf=use_Q_snprintf_instead
	)
endif()

add_library(materialsystem SHARED
	CColorCorrection.cpp
	CMaterial.cpp
	CMaterial_QueueFriendly.cpp
	CMaterialSubRect.cpp
	CMaterialVar.cpp
	cmatnullrendercontext.cpp
	ColorSpace.cpp
	CTexture.cpp
	ImagePacker.cpp
	mat_stub.cpp
	MaterialSystem_Global.cpp
	morph.cpp
	SubdMgr.cpp
	OcclusionQueryMgr.cpp
	ShaderSystem.cpp
	TextureManager.cpp
	pch_materialsystem.cpp
	CMaterialDict.cpp
	CMaterialSystem.cpp
	CMatLightmaps.cpp
	CMatPaintmaps.cpp
	CMatRenderContext.cpp
	CMatQueuedRenderContext.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(materialsystem
	bitmap
	mathlib
	shaderlib
	tier2
	vtf
)