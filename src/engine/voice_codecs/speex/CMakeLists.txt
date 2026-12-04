add_compile_definitions(SPEEX_EXPORTS)
include_directories(libspeex)

add_subdirectory(libspeex)

add_library(vaudio_speex SHARED
	../frame_encoder/voice_codec_frame.cpp
	VoiceEncoder_Speex.cpp
	${ENGINE_SRC_DIR}/tier1/interface.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(vaudio_speex speex)