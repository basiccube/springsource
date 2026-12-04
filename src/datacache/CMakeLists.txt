add_compile_definitions(MDLCACHE_DLL_EXPORT)

add_library(datacache SHARED
	datacache.cpp
	mdlcache.cpp
	resourceaccesscontrol.cpp
	precachesystem.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
	${ENGINE_INCLUDE_DIR}/studio_virtualmodel.cpp
	${ENGINE_SRC_DIR}/common/studiobyteswap.cpp
	${ENGINE_UTILS_INCLUDE_DIR}/datalinker.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(datacache
	tier3
	tier2
)