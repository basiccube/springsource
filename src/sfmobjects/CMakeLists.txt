add_compile_definitions(SFMOBJECTS_LIB)

include_directories(${ENGINE_SRC_DIR}/common/python)

set(SFMOBJECTS_SRC
	dmegrapheditorstate.cpp
	dmegrapheditorcurve.cpp
	dmeprojectedlight.cpp
	flexcontrolbuilder.cpp
	grapheditor.cpp
	grapheditorview.cpp
	loggraph.cpp
	sfmanimationsetutils.cpp
	sfmanimsetscriptcontext.cpp
	sfmphonemeextractor.cpp
	sfmrigutils.cpp
	sfmscriptcommands.cpp
	sfmscriptmgr.cpp
	sfmsession.cpp
)

add_library(sfmobjects ${SFMOBJECTS_SRC})