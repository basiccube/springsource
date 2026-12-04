find_package(Protobuf CONFIG REQUIRED)

include_directories(
	.
	steamextra
	${ENGINE_INCLUDE_DIR}/gcsdk
)

set(GCSDK_SRC
	stdafx.cpp
	gcclient.cpp
	gcconstants.cpp
	gclogger.cpp
	gcmsg.cpp
	gcsystemmsgs.cpp
	job.cpp
	jobmgr.cpp
	jobtime.cpp
	messagelist.cpp
	msgprotobuf.cpp
	netpacket.cpp
	netpacketpool.cpp
	protobufsharedobject.cpp
	sharedobject.cpp
	sharedobjectcache.cpp
	gcclient_sharedobjectcache.cpp
	string_misc.cpp
	steamextra/misc.cpp
	steamextra/rtime.cpp
	steamextra/steamid.cpp
	steamextra/tier1/hashglobals.cpp
	steamextra/tier1/tsmempool.cpp
	steamextra/tier1/tsmultimempool.cpp
)

set(GCSDK_PROTOBUF_SRC
	gcsdk_gcmessages.proto
	steammessages.proto
	base_gcmessages.proto
)

add_library(gcsdk
	${GCSDK_SRC}
	${GCSDK_PROTOBUF_SRC}
)
target_link_libraries(gcsdk protobuf::libprotobuf)

protobuf_gen(gcsdk ${ENGINE_SRC_DIR}/gcsdk)