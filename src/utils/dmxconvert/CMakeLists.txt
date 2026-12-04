add_executable(dmxconvert
	dmxconvert.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(dmxconvert
	appframework
	datamodel
	dmserializers
	mathlib
	tier2
)