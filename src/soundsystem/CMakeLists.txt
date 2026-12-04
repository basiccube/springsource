add_compile_definitions(SOUNDSYSTEM_EXPORTS)

add_library(soundsystem SHARED
	${ENGINE_INCLUDE_DIR}/sentence.cpp
	${ENGINE_INCLUDE_DIR}/phonemeconverter.cpp
	snd_audio_source.cpp
	snd_dev_wave.cpp
	snd_io.cpp
	snd_wave_mixer.cpp
	snd_wave_mixer_adpcm.cpp
	snd_wave_source.cpp
	soundsystem.cpp
	${ENGINE_OVERRIDE}
)

target_link_libraries(soundsystem
	dsound
	dxguid
	winmm
	mathlib
	tier2
)