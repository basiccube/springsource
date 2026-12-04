# Squirrel
if (BUILD_VSCRIPT_SQUIRREL)
add_subdirectory(squirrel)
endif()

# Lua
if (BUILD_VSCRIPT_LUA)
add_subdirectory(lua)
endif()