add_compile_definitions(
	PET_EXPORTS
	USE_BLOBULATOR
)

add_library(pet SHARED
	particlesystemdefinitionbrowser.cpp
	particlesystempropertiescontainer.cpp
	petdoc.cpp
	pettool.cpp
	${TOOLS_BASE_SRC}
)

target_link_libraries(pet
	particles
	blobulator
)