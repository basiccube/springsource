cmake_minimum_required(VERSION 3.15)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED True)

if(NOT CMAKE_BUILD_TYPE)
	message(STATUS "No build type specified, defaulting to Debug")
	set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type: Debug or Release" FORCE)
endif()

project(source C CXX)

macro(set_exe_entry ARG_TARGET)
	target_link_options(${ARG_TARGET} PUBLIC /ENTRY:WinMainCRTStartup /SUBSYSTEM:WINDOWS)
endmacro()

macro(set_qt5_app)
	include(${QT5_PATH}/qt5_application.cmake)
endmacro()

macro(set_qt5_library)
	include(${QT5_PATH}/qt5_library.cmake)
endmacro()

set(ENGINE_BUILD_PATH ${CMAKE_BINARY_DIR}/bld)
set(ENGINE_BIN_PATH ${ENGINE_BUILD_PATH}/bin)
set(ENGINE_UNITTESTS_PATH ${ENGINE_BIN_PATH}/unittests)

# Options
option(BUILD_CORE_LIBRARIES "Build core libraries" OFF)
option(BUILD_LIBRARIES "Build main engine libraries" OFF)
option(BUILD_SYSTEMS "Build engine systems" OFF)

option(BUILD_VPHYSICS "Build vphysics" OFF)
option(BUILD_GAMEUI "Build GameUI" OFF)

option(BUILD_VGUI "Build VGUI2" OFF)

option(BUILD_LAUNCHER "Build launcher" OFF)

option(BUILD_DEDICATED "Build dedicated server" OFF)
option(BUILD_SERVERBROWSER "Build server browser module" OFF)

option(BUILD_ENGINE "Build engine library" OFF)

option(BUILD_TOOLS "Build engine tools" OFF)
option(BUILD_UTILS "Build utils" OFF)
option(BUILD_HAMMER "Build Hammer" OFF)

option(BUILD_GAMES "Build game binaries" OFF)

option(BUILD_GAME_PORTAL2 "Build portal2" OFF)

option(BUILD_TOGL "Build ToGL" OFF)

option(BUILD_VSCRIPT "Build VScript library" OFF)
option(BUILD_VSCRIPT_LUA "Enable Lua VScript support" OFF)
option(BUILD_VSCRIPT_SQUIRREL "Enable Squirrel VScript support" OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${ENGINE_BIN_PATH})
set(CMAKE_SHARED_LIBRARY_PREFIX "")
set(CMAKE_SHARED_MODULE_PREFIX "")
set(CMAKE_STATIC_LIBRARY_PREFIX "")
set(VS_DEBUGGER_WORKING_DIRECTORY ${ENGINE_BUILD_PATH})

# qt 5
set(QT5_PATH ${CMAKE_SOURCE_DIR}/qt5)
set(QT5_INC_PATH ${QT5_PATH}/include)
set(QT5_LIB_PATH ${QT5_PATH}/lib)
set(QT5_BIN_PATH ${QT5_PATH}/bin)

if (EXISTS ${QT5_BIN_PATH})
	include(${QT5_PATH}/qt5_copy_dlls.cmake)
	include_directories(${QT5_INC_PATH})
	link_directories(${QT5_LIB_PATH})
else()
	message(WARNING "Qt5 not found in ${QT5_PATH}")
	set(QT5_MISSING ON)
endif()

include_directories(src)
add_subdirectory(src)

# Copy base engine files
if (EXISTS ${CMAKE_SOURCE_DIR}/content)
	add_custom_target(source_copy_content ALL)
	add_custom_command(
		TARGET source_copy_content POST_BUILD
		COMMAND ${CMAKE_COMMAND} -E copy_directory ${CMAKE_SOURCE_DIR}/content ${ENGINE_BUILD_PATH}
	)
endif()