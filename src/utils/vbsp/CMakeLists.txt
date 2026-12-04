add_compile_definitions(
	MACRO_MATHLIB
	PROTECTED_THINGS_DISABLE
)

if (WIN32)
	add_link_options(/LARGEADDRESSAWARE)
endif()

set(VBSP_SRC
	boundbox.cpp
	brushbsp.cpp
	${ENGINE_INCLUDE_DIR}/CollisionUtils.cpp
	csg.cpp
	cubemap.cpp
	detail.cpp
	detailobjects.cpp
	${ENGINE_INCLUDE_DIR}/disp_common.cpp
	disp_ivp.cpp
	${ENGINE_INCLUDE_DIR}/disp_powerinfo.cpp
	disp_vbsp.cpp
	faces.cpp
	glfile.cpp
	ivp.cpp
	leakfile.cpp
	${ENGINE_INCLUDE_DIR}/loadcmdline.cpp
	${ENGINE_INCLUDE_DIR}/lumpfiles.cpp
	map.cpp
	manifest.cpp
	materialpatch.cpp
	materialsub.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/mstristrip.cpp
	nodraw.cpp
	normals.cpp
	overlay.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	portals.cpp
	prtfile.cpp
	StaticProp.cpp
	textures.cpp
	tree.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/utilmatlib.cpp
	vbsp.cpp
	worldvertextransitionfixup.cpp
	writebsp.cpp
	${ENGINE_INCLUDE_DIR}/zip_utils.cpp
	${ENGINE_OVERRIDE}
	
	# Common Files
	${ENGINE_UTILS_INCLUDE_DIR}/bsplib.cpp
	${ENGINE_INCLUDE_DIR}/builddisp.cpp
	${ENGINE_INCLUDE_DIR}/ChunkFile.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/map_shared.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/pacifier.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/polylib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	${ENGINE_SRC_DIR}/common/vmfentitysupport.cpp
	${ENGINE_SRC_DIR}/common/vmfmeshdatasupport.cpp
)

if (WIN32)
	list(APPEND VBSP_SRC
		${ENGINE_INCLUDE_DIR}/ScratchPad3D.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/scratchpad_helpers.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/tools_minidump.cpp
	)
else()
	list(APPEND VBSP_SRC
		${ENGINE_SRC_DIR}/filesystem/linux_support.cpp
		${ENGINE_UTILS_INCLUDE_DIR}/threads_posix.cpp
	)
endif()

add_executable(vbsp ${VBSP_SRC})

target_link_libraries(vbsp
	bitmap
	fgdlib
	mathlib
	vtf
	tier2
)