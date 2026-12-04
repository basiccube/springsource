add_compile_definitions(
	_NO_EXCEPTIONS
	_LZMA_PROB32
)

include_directories(C)

add_library(lzma
	lzma.cpp
	
	# 7-zip Common
	C/7zip/Common/OutBuffer.cpp
	C/7zip/Common/StreamUtils.cpp
	
	# Common
	C/Common/Alloc.cpp
	C/Common/CRC.cpp
	
	# LZ
	C/7zip/Compress/LZ/LZInWindow.cpp
	C/7zip/Compress/LZ/LZOutWindow.cpp
	
	# LZMA
	C/7zip/Compress/LZMA/LZMADecoder.cpp
	C/7zip/Compress/LZMA/LZMAEncoder.cpp
	
	# LZMA (C)
	C/7zip/Compress/LZMA_C/LzmaDecode.c
	
	# RangeCoder
	C/7zip/Compress/RangeCoder/RangeCoderBit.cpp
)