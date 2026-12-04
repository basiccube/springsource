if (WIN32)
	include_directories(${ENGINE_THIRDPARTY_DIR}/dxsdk/include)
endif()

set(BITMAP_SRC
	bitmap.cpp
	ImageByteSwap.cpp
	colorconversion.cpp
	floatbitmap.cpp
	floatbitmap2.cpp
	floatbitmap3.cpp
	floatbitmap_bilateralfilter.cpp
	floatcubemap.cpp
	imageformat.cpp
	psd.cpp
	psheet.cpp
	resample.cpp
	tgaloader.cpp
	texturepacker.cpp
	tgawriter.cpp
)

if (WIN32)
	list(APPEND BITMAP_SRC
		floatbitmap4.cpp
	)
endif()

add_library(bitmap ${BITMAP_SRC})

if (WIN32)
	target_link_libraries(bitmap
		nvtc
		ATI_Compress_MT_VC8
	)
endif()