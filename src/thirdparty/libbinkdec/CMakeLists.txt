add_compile_definitions(BINKDEC_EXPORT)
set(CMAKE_CXX_STANDARD 20)

include_directories(
	include
	src
)

set(LIBBINKDEC_SRC
	src/avfft.cpp
	src/dct.cpp
	src/dct32.cpp
	src/fft.cpp
	src/mdct.cpp
	src/rdft.cpp
	src/BinkAudio.cpp
	src/BinkDecoder.cpp
	src/BinkVideo.cpp
	src/BitReader.cpp
	src/FileStream.cpp
	src/HuffmanVLC.cpp
	src/interface.cpp
	src/Util.cpp
)

add_library(libbinkdec SHARED ${LIBBINKDEC_SRC})