include(FetchContent)

FetchContent_Declare(
	Protobuf
	GIT_REPOSITORY	https://github.com/protocolbuffers/protobuf.git
	GIT_TAG			ab5b61bf2f0fb1ac485be1b82fffca153c2509ed # v3.11.1 - newer versions are incompatible
	
	SOURCE_SUBDIR	cmake
	FIND_PACKAGE_ARGS
)

set(CMAKE_POLICY_VERSION_MINIMUM 3.5 CACHE INTERNAL "")
set(protobuf_BUILD_TESTS OFF CACHE INTERNAL "")
FetchContent_MakeAvailable(Protobuf)

set(ENGINE_PROTOBUF_DIR ${protobuf_SOURCE_DIR}/src)
include_directories(${ENGINE_PROTOBUF_DIR})

set(PROTOBUF_DEFAULT_IMPORT_LIST
	${ENGINE_PROTOBUF_DIR}
	${ENGINE_SRC_DIR}/common
)

macro(protobuf_gen ARG_TARGET ARG_DESTDIR)
	protobuf_generate(
		TARGET ${ARG_TARGET}
		IMPORT_DIRS ${PROTOBUF_DEFAULT_IMPORT_LIST} ${ARG_DESTDIR}
		PROTOC_OUT_DIR ${ARG_DESTDIR}
	)
endmacro()

macro(protobuf_gen_out ARG_TARGET ARG_OUTVAR ARG_DESTDIR)
	protobuf_generate(
		TARGET ${ARG_TARGET}
		OUT_VAR ${ARG_OUTVAR}
		IMPORT_DIRS ${PROTOBUF_DEFAULT_IMPORT_LIST} ${ARG_DESTDIR}
		PROTOC_OUT_DIR ${ARG_DESTDIR}
	)
endmacro()