add_compile_definitions(
	VRAD
	PROTECTED_THINGS_DISABLE
)

if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

set(VRAD_SRC
	${ENGINE_INCLUDE_DIR}/BSPTreeData.cpp
	${ENGINE_INCLUDE_DIR}/disp_common.cpp
	${ENGINE_INCLUDE_DIR}/disp_powerinfo.cpp
	disp_vrad.cpp
	imagepacker.cpp
	incremental.cpp
	leaf_ambient_lighting.cpp
	lightmap.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	macro_texture.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	radial.cpp
	SampleHash.cpp
	trace.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/utilmatlib.cpp
	vismat.cpp
	vrad.cpp
	vrad_dispcoll.cpp
	vraddetailprops.cpp
	vraddisps.cpp
	vraddll.cpp
	vradstaticprops.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_OVERRIDE}
	
	# Common
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_INCLUDE_DIR}/builddisp.cpp
	${ENGINE_INCLUDE_DIR}/chunkfile.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_INCLUDE_DIR}/dispcoll_common.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/map_shared.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/polylib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	
	# Public
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_INCLUDE_DIR}/scratchpad3d.cpp
	${ENGINE_INCLUDE_DIR}/scratchpadutils.cpp
)

if (WIN32)
	list(APPEND VRAD_SRC
		${ENGINE_UTILS_INCLUDE_DIR}/MySqlDatabase.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	)
else()
	list(APPEND VRAD_SRC
		${ENGINE_SRC_DIR}/filesystem/linux_support.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads_posix.cpp
	)
endif()

add_library(vrad_dll SHARED ${VRAD_SRC})

target_link_libraries(vrad_dll
	bitmap
	mathlib
	raytrace
	vtf
	tier2
)