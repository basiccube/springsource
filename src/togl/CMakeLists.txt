add_subdirectory(glad)

add_compile_definitions(
	TOGL_DLL_EXPORT
	DX_TO_GL_ABSTRACTION
	PROTECTED_THINGS_ENABLE
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
)

add_library(togl SHARED
	dx9asmtogl2.cpp
	dxabstract.cpp
	glentrypoints.cpp
	glmgr.cpp
	glmgrbasics.cpp
	glmgr_flush.inl
	cglmtex.cpp
	cglmfbo.cpp
	cglmprogram.cpp
	cglmbuffer.cpp
	cglmquery.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(togl
	glad
	mathlib
	tier2
)