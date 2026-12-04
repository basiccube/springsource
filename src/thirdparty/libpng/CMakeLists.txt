include_directories(${ENGINE_SRC_DIR}/thirdparty/zlib)

set(LIBPNG_SRC
	png.c
	pngerror.c
	pngget.c
	pngmem.c
	pngpread.c
	pngread.c
	pngrio.c
	pngrtran.c
	pngrutil.c
	pngset.c
	pngtrans.c
	pngwio.c
	pngwrite.c
	pngwtran.c
	pngwutil.c
)

add_library(libpng ${LIBPNG_SRC})
target_link_libraries(libpng zlib)