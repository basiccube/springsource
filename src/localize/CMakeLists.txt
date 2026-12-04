add_library(localize SHARED
	localize.cpp
	${ENGINE_INCLUDE_DIR}/registry.cpp
	${ENGINE_INCLUDE_DIR}/UnicodeFileHelpers.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(localize tier2)