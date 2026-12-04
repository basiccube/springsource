add_compile_definitions(COMMEDIT_EXPORTS)

add_library(commedit SHARED
	commeditdoc.cpp
	commedittool.cpp
	commentarynodebrowserpanel.cpp
	commentarypropertiespanel.cpp
	dmecommentarynodeentity.cpp
	${TOOLS_BASE_SRC}
)