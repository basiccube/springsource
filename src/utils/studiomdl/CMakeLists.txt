add_compile_definitions(PROTECTED_THINGS_DISABLE)
include_directories(../nvtristriplib)

set(STUDIOMDL_SRC
	${ENGINE_UTILS_INCLUDE_DIR}/cmdlib.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/datalinker.cpp
	collisionmodel.cpp
	collisionmodelsource.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	dmxsupport.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_helpers.cpp
	${ENGINE_INCLUDE_DIR}/filesystem_init.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/filesystem_tools.cpp
	hardwarematrixstate.cpp
	hardwarevertexcache.cpp
	${ENGINE_INCLUDE_DIR}/interpolatortypes.cpp
	${ENGINE_INCLUDE_DIR}/mdlobjects/mdlobjects.cpp
	${ENGINE_INCLUDE_DIR}/movieobjects/movieobjects_compiletools.cpp
	mrmsupport.cpp
	objsupport.cpp
	optimize_subd.cpp
	optimize.cpp
	perfstats.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/physdll.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/scriplib.cpp
	simplify.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
	${ENGINE_SRC_DIR}/common/studiobyteswap.cpp
	studiomdl.cpp
	UnifyLODs.cpp
	v1support.cpp
	write.cpp
)

set(STUDIOMDL_LIBRARIES
	appframework
	bonesetup
	datamodel
	dmserializers
	dmeutils
	mathlib
	meshutils
	mdlobjects
	movieobjects
	nvtristrip
	resourcefile
	tier3
	tier2
)

# studiomdl
add_executable(studiomdl ${STUDIOMDL_SRC})
target_link_libraries(studiomdl ${STUDIOMDL_LIBRARIES})

# mdlcompile - aka studiomdl but dmx support
add_executable(mdlcompile ${STUDIOMDL_SRC})
target_link_libraries(mdlcompile ${STUDIOMDL_LIBRARIES})
target_compile_definitions(mdlcompile PUBLIC MDLCOMPILE)