add_compile_definitions(
	IFM_EXPORTS
	IFM_DISABLE_COMICCREATOR
)

include_directories(
	.
	${ENGINE_SRC_DIR}/common
	${ENGINE_SRC_DIR}/common/python
)

add_library(ifm SHARED
	# IFM
	AnimationSetCreateDialog.cpp
	AnimationSetEditor.cpp
	AnimationSetEditorController.cpp
	AnimSetTimelineOverlayPanel.cpp
	AnimSetAttributeSliderPanel.cpp
	AnimSetPresetFaderPanel.cpp
	ClipBrowserClientArea.cpp
	ClipBrowserPage.cpp
	ClipEditorBasePage.cpp
	ClipEditorStoryboardPage.cpp
	ClipEditorTimelinePage.cpp
	ClipPlayer.cpp
	ClipScrubber.cpp
	ClipTimeline.cpp
	CompositingMaterialProxies.cpp
	CreateSFMAnimation.cpp
	dmearcballrenderable.cpp
	dmecolorcorrectionfxclip.cpp
	dmegamecommand.cpp
	dmegameparticlesystem.cpp
	dmegametempent.cpp
	dmehslgrainfxclip.cpp
	dmeenginepostfxclip.cpp
	dmeparticlesystem.cpp
	DmePuppet.cpp
	DmePuppetCollide.cpp
	dmeviewportfxclip.cpp
	FilmStripPanel.cpp
	grapheditorpanel.cpp
	grapheditortoolbar.cpp
	ifm_dragdrop.cpp
	ifm_edgethumb.cpp
	ifm_inoutthumb.cpp
	ifm_mouseoperations.cpp
	infopage.cpp
	midiutils.cpp
	MouseDragOperation.cpp
	MouseMessageForwardingPanel.cpp
	MovieDoc.cpp
	movielayoff.cpp
	MovieMaker.cpp
	particlesystemquery.cpp
	posterlayoff.cpp
	PropertiesContainer.cpp
	qtremotematerial.cpp
	rollstickhelper.cpp
	ScriptEditorPage.cpp
	SetClipNameDialog.cpp
	SetSoundNameDialog.cpp
	SetProgressiveRefinementDialog.cpp
	sfm_utils.cpp
	sfm_renderutils.cpp
	statusbar.cpp
	StatusBarColorPicker.cpp
	TimeCode.cpp
	TimeSelectionOps.cpp
	TimeSelectionUIPanel.cpp
	TrackGroupSplitter.cpp
	TrackGroupVisibilityPanel.cpp
	videocachectrl.cpp
	cbase.cpp
	
	# 3D Tools
	3dcameratool.cpp
	3dmovetransformtool.cpp
	base3dviewporttool.cpp
	ifmrenderable.cpp
	ToolViewportBase.cpp
	ToolViewportPage.cpp
	ToolViewportFullscreenPage.cpp
	ViewPortArea.cpp
	dmetransformpath.cpp
	transformmanipulator.cpp
	
	# Public
	${ENGINE_INCLUDE_DIR}/tools/bonelist.cpp
	${ENGINE_INCLUDE_DIR}/collisionutils.cpp
	${ENGINE_INCLUDE_DIR}/movieobjects/movieobjects.cpp
	${ENGINE_INCLUDE_DIR}/sfmobjects/sfmobjects.cpp
	${ENGINE_INCLUDE_DIR}/tier1/interpolatedvar.cpp
	${ENGINE_INCLUDE_DIR}/sentence.cpp
	${ENGINE_INCLUDE_DIR}/studio_virtualmodel.cpp
	${ENGINE_INCLUDE_DIR}/jigglebones.cpp
	
	${TOOLS_BASE_SRC}
)

target_link_libraries(ifm
	bitmap
	dmeutils
	meshutils
	sfmobjects
	socketlib
	# Python
	python26
	valvepython
	swig_datamodel_lib_python
)

if (WIN32)
	target_link_libraries(ifm
		winmm
	)
endif()