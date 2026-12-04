add_compile_definitions(
	STUDIORENDER_EXPORTS
	PROTECTED_THINGS_ENABLE
)

add_library(studiorender SHARED
	studiorender.cpp
	studiorendercontext.cpp
	flexrenderdata.cpp
	r_studio.cpp
	r_studiodecal.cpp
	r_studiodraw.cpp
	r_studiodraw_computeflexedvertex.cpp
	r_studioflex.cpp
	r_studiosubd.cpp
	r_studiosubd_patches.cpp
	r_studiogettriangles.cpp
	r_studiolight.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(studiorender
	bitmap
	mathlib
	vstdlib
	tier3
	tier2
)