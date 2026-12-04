add_compile_definitions(
	SHADER_DLL_EXPORT
	PROTECTED_THINGS_ENABLE
)

add_library(shaderapiempty SHARED
	shaderapiempty.cpp
	${ENGINE_OVERRIDE}
)