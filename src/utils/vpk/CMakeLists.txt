add_executable(vpk
	packtest.cpp
)

target_link_libraries(vpk
	bitmap
	mathlib
	vpklib
	tier2
)