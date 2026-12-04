add_compile_definitions(TIER1_STATIC_LIB)

set(TIER1_SRC
	appinstance.cpp
	bitbuf.cpp
	newbitbuf.cpp
	byteswap.cpp
	characterset.cpp
	checksum_crc.cpp
	checksum_md5.cpp
	checksum_sha1.cpp
	circularbuffer.cpp
	commandbuffer.cpp
	convar.cpp
	datamanager.cpp
	diff.cpp
	exprevaluator.cpp
	floatprint.cpp
	generichash.cpp
	interface.cpp
	keyvalues.cpp
	kvpacker.cpp
	lzmaDecoder.cpp
	lzss.cpp
	mempool.cpp
	memstack.cpp
	NetAdr.cpp
	splitstring.cpp
	rangecheckedvar.cpp
	stringpool.cpp
	strtools.cpp
	tier1.cpp
	tier1_logging.cpp
	timeutils.cpp
	uniqueid.cpp
	utlbuffer.cpp
	utlbufferutil.cpp
	utlsoacontainer.cpp
	utlstring.cpp
	utlstringtoken.cpp
	utlsymbol.cpp
	miniprofiler_hash.cpp
	memoverride_dummy.cpp
)

if (WIN32)
	list(APPEND TIER1_SRC
		processor_detect.cpp
	)
else()
	list(APPEND TIER1_SRC
		processor_detect_linux.cpp
		pathmatch.cpp
	)
endif()

add_library(tier1 ${TIER1_SRC})

if (WIN32)
	target_link_libraries(tier1 rpcrt4)
endif()