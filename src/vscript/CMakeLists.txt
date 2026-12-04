add_compile_definitions(
	VSCRIPT_DLL_EXPORT
	LUA_MOD_CASE_INSENSITIVE
)

if (WIN32)
	add_compile_definitions(MSVC)
endif()

if (BUILD_VSCRIPT_LUA)
	add_compile_definitions(VSCRIPT_LUA)
endif()
if (BUILD_VSCRIPT_SQUIRREL)
	add_compile_definitions(VSCRIPT_SQUIRREL)
endif()

add_subdirectory(languages)

add_library(vscript SHARED
	vscript.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(vscript mathlib)

if (BUILD_VSCRIPT_GAMEMONKEY)
	target_link_libraries(vscript vgm)
endif()
if (BUILD_VSCRIPT_LUA)
	target_link_libraries(vscript vlua)
endif()
if (BUILD_VSCRIPT_SQUIRREL)
	target_link_libraries(vscript vsquirrel)
endif()