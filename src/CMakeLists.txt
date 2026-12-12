set(ENGINE_SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR})
set(ENGINE_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/public)
set(ENGINE_UTILS_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/utils/common)
set(ENGINE_THIRDPARTY_DIR ${CMAKE_CURRENT_SOURCE_DIR}/thirdparty)

set(ENGINE_MEMOVERRIDE ${ENGINE_INCLUDE_DIR}/tier0/memoverride.cpp)
set(ENGINE_DEBUG_DLL_CHECK ${ENGINE_SRC_DIR}/common/debug_dll_check.cpp)

set(ENGINE_OVERRIDE
	${ENGINE_MEMOVERRIDE}
	${ENGINE_DEBUG_DLL_CHECK}
)

include_directories(
	common
	thirdparty
	${ENGINE_INCLUDE_DIR}
	${ENGINE_INCLUDE_DIR}/tier0
	${ENGINE_INCLUDE_DIR}/tier1
)

# MSVC compile and link options
add_compile_options(
	/MP				# Multiprocess compilation
	/W4				# Warning level 4
	/GF				# Enable string pooling
	/fp:precise		# Precise floating-point model
	/GR				# Enable runtime type information
	/Gw				# Enable whole-program global data optimization
	/TP				# Compile all files as C++
	/EHsc			# Set exception handling model
	/Zi				# Generate complete debug info
	/Zc:externC-	# Enforce standard C++ rules for extern "C"
)

add_compile_definitions(
	_CRT_SECURE_NO_DEPRECATE
	_CRT_NONSTDC_NO_DEPRECATE

	_VCRUNTIME_EXTRA_DISABLED_WARNINGS=4005
	
	COMPILER_MSVC
	PLATFORM_WINDOWS
)

if (QT5_MISSING)
	add_compile_definitions(QT5_MISSING)
endif()

add_link_options(
	/NODEFAULTLIB:libc
	/NODEFAULTLIB:libcd
	/DEBUG
)

# Platform-specific defines
if (WIN32)
	if (CMAKE_SIZEOF_VOID_P EQUAL 8)
		add_compile_definitions(
			PLATFORM_64BITS
			COMPILER_MSVC64
			WIN64
			_WIN64
		)
		set(OS_WIN64 ON)
	else()
		add_compile_definitions(COMPILER_MSVC32)
		set(OS_WIN32 ON)
	endif()
	
	set(OS_WINDOWS ON)
	
	add_compile_definitions(_DLL_EXT=.dll)
else()
	add_compile_definitions(_DLL_EXT=.so)
endif()

# Debug/Release configuration
if (CMAKE_BUILD_TYPE STREQUAL Debug)
	add_compile_options(/Od /Gm /RTC1)
	add_compile_definitions(DEBUG)
	set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreadedDebug")
	add_link_options(/INCREMENTAL /MAP)
else()
	add_compile_options(/O2 /Ob2 /Oi /Ot /Gy)
	add_compile_definitions(NDEBUG)
	set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded")
	add_link_options(/OPT:REF /OPT:ICF)
endif()

# Thirdparty libraries
include(thirdparty/setup_thirdparty.cmake)
add_subdirectory(thirdparty)

# Essential core libraries
if (BUILD_CORE_LIBRARIES)
add_subdirectory(tier0)
link_libraries(tier0)

add_subdirectory(interfaces)
link_libraries(interfaces)

add_subdirectory(tier1)
link_libraries(tier1)

add_subdirectory(vstdlib)
link_libraries(vstdlib)

add_subdirectory(tier2)
add_subdirectory(tier3)
add_subdirectory(mathlib)
endif()

# Libraries
if (BUILD_LIBRARIES)
add_subdirectory(kv3lib)
add_subdirectory(vpklib)
add_subdirectory(unitlib)
add_subdirectory(datacache)
add_subdirectory(datamodel)
add_subdirectory(dmserializers)
add_subdirectory(dmxloader)
add_subdirectory(dmxedit)
add_subdirectory(dmeutils)
add_subdirectory(filesystem)
add_subdirectory(raytrace)
add_subdirectory(choreoobjects)
add_subdirectory(appframework)
add_subdirectory(avi)
add_subdirectory(bitmap)
add_subdirectory(vtf)
add_subdirectory(scenefilecache)
add_subdirectory(resourcefile)
add_subdirectory(responserules)
add_subdirectory(fgdlib)
add_subdirectory(materialobjects)
add_subdirectory(mdlobjects)
add_subdirectory(movieobjects)
add_subdirectory(blobulator)
add_subdirectory(particles)
add_subdirectory(sfmobjects)
add_subdirectory(studiorender)
add_subdirectory(meshutils)
add_subdirectory(bonesetup)
add_subdirectory(fow)
add_subdirectory(videocfg)
add_subdirectory(mdllib)
add_subdirectory(socketlib)
add_subdirectory(localize)
add_subdirectory(gcsdk)
add_subdirectory(vaudio_minimp3)
endif()

if (BUILD_VPHYSICS)
add_subdirectory(ivp)
add_subdirectory(vphysics)
endif()

if (BUILD_VSCRIPT)
add_subdirectory(vscript)
endif()

# TODO: Fix ToGL
if (BUILD_TOGL)
#add_subdirectory(togl)
endif()

# Systems
if (BUILD_SYSTEMS)
add_subdirectory(materialsystem)
add_subdirectory(soundsystem)
add_subdirectory(soundemittersystem)
add_subdirectory(inputsystem)
endif()

# VGUI
if (BUILD_VGUI)
add_subdirectory(vgui2)
endif()

# Utilities & Engine Tools
add_subdirectory(utils)
if (BUILD_TOOLS)
add_subdirectory(tools)
endif()

if (BUILD_ENGINE)
add_subdirectory(engine)
endif()

if (BUILD_GAMES)
add_subdirectory(game)
endif()

# Hammer
if (BUILD_HAMMER)
add_subdirectory(hammer)
add_subdirectory(hammer_launcher)
endif()

if (BUILD_SERVERBROWSER)
add_subdirectory(serverbrowser)
endif()

# Launcher Executables
if (BUILD_LAUNCHER)
add_subdirectory(launcher)
add_subdirectory(launcher_main)
if (NOT QT5_MISSING)
add_subdirectory(launcher_qt5)
endif()
endif()

# Dedicated Server
if (BUILD_DEDICATED)
add_subdirectory(dedicated)
add_subdirectory(dedicated_main)
endif()