add_compile_definitions(FAST_MATERIALVAR_ACCESS)

link_libraries(mathlib shaderlib)
if (WIN32)
	include_directories(${ENGINE_THIRDPARTY_DIR}/dxsdk/include)
endif()

include_directories(fxcinc vshinc)

set(STDSHADER_SRC
	../shader_dll_verify.cpp
	${ENGINE_OVERRIDE}
)

set(STDSHADER_DX_SRC
	${ENGINE_SRC_DIR}/tier1/checksum_crc.cpp
	${ENGINE_SRC_DIR}/tier1/checksum_md5.cpp
	${STDSHADER_SRC}
)

# stdshader_dbg
add_library(stdshader_dbg SHARED
	BaseVSShader.cpp
	debugdepth.cpp
	DebugDrawEnvmapMask.cpp
	debugluxel.cpp
	debugnormalmap.cpp
	debugtangentspace.cpp
	fillrate.cpp
	${STDSHADER_SRC}
)

target_compile_definitions(stdshader_dbg PUBLIC STDSHADER_DBG_DLL_EXPORT)

# stdshader_dx9
set(STDSHADER_DX9_SRC
	aftershock.cpp
	aftershock_helper.cpp
	accumbuff4sample.cpp
	accumbuff5sample.cpp
	BaseVSShader.cpp
	bik_dx90.cpp
	black.cpp
	Bloom.cpp
	BlurFilterX.cpp
	BlurFilterY.cpp
	BufferClearObeyStencil_dx9.cpp
	cable_dx9.cpp
	cloak.cpp
	cloak_blended_pass_helper.cpp
	cloak_dx9_helper.cpp
	colorcorrection.cpp
	debugmrttexture.cpp
	debugtextureview.cpp
	DecalModulate_dx9.cpp
	DepthOfField_dx9.cpp
	depthwrite.cpp
	Downsample.cpp
	downsample_nohdr.cpp
	Engine_Post_dx9.cpp
	emissive_scroll_blended_pass_helper.cpp
	eye_refract.cpp
	eye_refract_helper.cpp
	eyes_dx8_dx9_helper.cpp
	eyes_dx9.cpp
	eyeglint_dx9.cpp
	flesh_interior_blended_pass_helper.cpp
	floatcombine.cpp
	floatcombine_autoexpose.cpp
	floattoscreen.cpp
	floattoscreen_vanilla.cpp
	gamecontrols.cpp
	HDRCombineTo16Bit.cpp
	HDRSelectRange.cpp
	hsl_filmgrain_pass1.cpp
	hsl_filmgrain_pass2.cpp
	filmgrain.cpp
	filmdust.cpp
	hsv.cpp
	introscreenspaceeffect.cpp
	lightmappedgeneric_dx9.cpp
	lightmappedgeneric_dx9_helper.cpp
	lightmappedpaint_dx9_helper.cpp
	lightmappedreflective.cpp
	modulate_dx9.cpp
	MonitorScreen_dx9.cpp
	motion_blur_dx9.cpp
	object_motion_blur_dx9.cpp
	occlusion_dx9.cpp
	paintblob_dx9.cpp
	paintblob_helper.cpp
	particlelitgeneric_dx9.cpp
	particlelitgeneric_dx9_helper.cpp
	particlesphere_dx9.cpp
	portal.cpp
	portalstaticoverlay.cpp
	portal_refract.cpp
	portal_refract_helper.cpp
	proto_ice.cpp
	proto_ice_helper.cpp
	prototype.cpp
	prototype_helper.cpp
	refract.cpp
	refract_dx9_helper.cpp
	sample4x4.cpp
	sample4x4_blend.cpp
	screenspace_general.cpp
	shadow.cpp
	shadowbuild_dx9.cpp
	shadowmodel_dx9.cpp
	shatteredglass.cpp
	showz.cpp
	solidenergy_dx9.cpp
	solidenergy_dx9_helper.cpp
	phong_dx9_helper.cpp
	sky_hdr_dx9.cpp
	splinerope.cpp
	sprite_dx9.cpp
	spritecard.cpp
	teeth.cpp
	TreeLeaf.cpp
	unlitgeneric_dx9.cpp
	unlittwotexture_dx9.cpp
	vertexlitgeneric_dx9.cpp
	vertexlitgeneric_dx9_helper.cpp
	volume_clouds.cpp
	volume_clouds_helper.cpp
	vortwarp_dx9.cpp
	water.cpp
	windowimposter_dx90.cpp
	wireframe_dx9.cpp
	worldimposter.cpp
	worldtwotextureblend.cpp
	worldvertextransition.cpp
	worldvertextransition_dx8_helper.cpp
	writez_dx9.cpp
	writestencil_dx9.cpp
	${STDSHADER_DX_SRC}
)

if (WIN32)
	list(APPEND STDSHADER_DX9_SRC
		Blob_dx9.cpp
		Blob_helper.cpp
		debugmorphaccumulator_dx9.cpp
		IceSurface_dx9.cpp
		IceSurface_helper.cpp
		lightshafts.cpp
		lightshafts_helper.cpp
		morphaccumulate_dx9.cpp
		morphweight_dx9.cpp
		multiblend.cpp
		multiblend_dx9_helper.cpp
		parallaxtest.cpp
		projected.cpp
		projected_dx9_helper.cpp
		sfm_blurfilterx.cpp
		sfm_blurfiltery.cpp
		sfm_shape.cpp
		sfm_downsample.cpp
		sfm_integercombine.cpp
		sfm_ambientocclusion.cpp
		sfm_ao_blur.cpp
	)
endif()

add_library(stdshader_dx9 SHARED ${STDSHADER_DX9_SRC})

target_compile_definitions(stdshader_dx9 PUBLIC STDSHADER_DX9_DLL_EXPORT)
if (WIN32)
	target_compile_definitions(stdshader_dx9 PUBLIC USE_ACTUAL_DX)
endif()