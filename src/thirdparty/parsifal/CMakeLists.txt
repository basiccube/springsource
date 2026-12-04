include_directories(${ENGINE_INCLUDE_DIR}/parsifal)

add_library(parsifal
	bistream.c
	dtdvalid.c
	encoding.c
	parsifal.c
	xmlhash.c
	xmlpool.c
	xmlsbuf.c
	xmlvect.c
)