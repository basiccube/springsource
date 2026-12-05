add_executable(mdlinfo
	main.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
)

target_link_libraries(mdlinfo
	appframework
	mathlib
	tier3
	tier2
)