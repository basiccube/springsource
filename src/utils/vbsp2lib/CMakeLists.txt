add_compile_definitions(
	MACRO_MATHLIB
	PROTECTED_THINGS_DISABLE
)

include_directories(${ENGINE_INCLUDE_DIR}/vbsp2lib)

add_library(vbsp2lib
	bsp2gl.cpp
	lightmaptransfer.cpp
	physicsbuild.cpp
	serializesimplebspfile.cpp
	simplebspfile.cpp
	simplemapfile.cpp
	vbspmathutil.cpp
	
	# Common
	${ENGINE_INCLUDE_DIR}/builddisp.cpp
	${ENGINE_INCLUDE_DIR}/chunkfile.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/disp_common.cpp
	${ENGINE_INCLUDE_DIR}/disp_powerinfo.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/utilmatlib.cpp
)