add_compile_definitions(UNITLIB_DLL_EXPORT)

add_library(unitlib SHARED
	unitlib.cpp
	${ENGINE_OVERRIDE}
)