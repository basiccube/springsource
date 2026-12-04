# Portal 2 Puzzle Maker
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${ENGINE_BUILD_PATH}/bin)

add_compile_definitions(PORTAL2_PUZZLEMAKER)

include_directories(
	${ENGINE_INCLUDE_DIR}/jpeglib
	${ENGINE_SRC_DIR}/game/shared
)

set(PUZZLEMAKER_SRC
	stdafx.cpp
	actionfactory.cpp
	actions.cpp
	antline_texture_manager.cpp
	baserenderable.cpp
	brushcreation.cpp
	carat.cpp
	datamodel.cpp
	exportplane.cpp
	exportsolid.cpp
	intvector.cpp
	itemvmfexport.cpp
	keybindings.cpp
	keyvalues_qt.cpp
	mainwindow.cpp
	puzzlemaker_internal.cpp
	puzzlemaker_jpeg.cpp
	reader3ds.cpp
	render_batch.cpp
	render_utils.cpp
	save_versioning.cpp
	utils.cpp
	vbsp_test.cpp
	viewport.cpp
	
	# Items
	editoritembase.cpp
	editoritemconnection.cpp
	editoritemconnectionantline.cpp
	editoritemfactory.cpp
	itemangledpanel.cpp
	itembarrieranchor.cpp
	itembarrierextent.cpp
	itembarrierhazard.cpp
	itembarrierhazardextent.cpp
	itembasedropper.cpp
	itembuttonfloor.cpp
	itemcatapult.cpp
	itemcatapulttarget.cpp
	itemcube.cpp
	itemcubedropper.cpp
	itemexitdoor.cpp
	itemgoo.cpp
	itemlaseremitter.cpp
	itemlightbridge.cpp
	itemlightstrip.cpp
	itempaintdropper.cpp
	itempaintsplat.cpp
	itempanelflip.cpp
	itempedestalbutton.cpp
	itempistonplatform.cpp
	itempistonplatformextent.cpp
	itemrailplatform.cpp
	itemrailplatformextent.cpp
	itemstairs.cpp
	itemtbeam.cpp
	itemturret.cpp
	
	# UI
	editoruibordercontrols.cpp
	editoruibudgetbar.cpp
	editoruicallbacks.cpp
	editoruicheckbox.cpp
	editoruiconnectionview.cpp
	editoruidraggablebutton.cpp
	editoruilabel.cpp
	editoruimainmenu.cpp
	editoruimanager.cpp
	editoruimenu.cpp
	editoruipalette.cpp
	editoruipanel.cpp
	editoruipushbutton.cpp
	editoruisubmenu.cpp
	editoruisubmenuitem.cpp
	editoruitimeritem.cpp
	editoruitoolbar.cpp
)

# puzzlemaker_lib
add_library(puzzlemaker_lib ${PUZZLEMAKER_SRC})

# puzzlemaker_dll
add_library(puzzlemaker_dll SHARED
	${PUZZLEMAKER_SRC}
	${ENGINE_OVERRIDE}
	
	${ENGINE_SRC_DIR}/common/imageutils.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/studio.cpp
)

target_compile_definitions(puzzlemaker_dll PUBLIC PUZZLEMAKER_DLL_EXPORT)
target_include_directories(puzzlemaker_dll PUBLIC ${ENGINE_THIRDPARTY_DIR}/zlib)

target_link_libraries(puzzlemaker_dll
	bitmap
	bonesetup
	dmxloader
	mathlib
	jpeglib
	libpng
	vgui_controls
	zlib
	tier3
	tier2
)

# puzzlemaker (qt)
# add_executable(puzzlemaker
	# ${PUZZLEMAKER_SRC}
	# ${ENGINE_OVERRIDE}
# )

# target_link_libraries(puzzlemaker
	# dmxloader
	# jpeglib
	# mathlib
	# tier3
	# tier2
# )