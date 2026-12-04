add_compile_definitions(
	TIER0_DLL_EXPORT
	CROSS_PLATFORM_VERSION=1
)

set(TIER0_SRC
	assert_dialog.cpp
	commandline.cpp
	cpu.cpp
	cputopology.cpp
	dbg.cpp
	etwprof.cpp
	fasttimer.cpp
	logging.cpp
	mem.cpp
	mem_helpers.cpp
	memdbg.cpp
	memvirt.cpp
	memstd.cpp
	memvalidate.cpp
	dynfunction.cpp
	minidump.cpp
	tier0_strtools.cpp
	miniprofiler.cpp
	platform_independent.cpp
	platwindow.cpp
	progressbar.cpp
	security.cpp
	stackstats.cpp
	stacktools.cpp
	systeminformation.cpp
	threadtools.cpp
	tslist.cpp
	vatoms.cpp
	vprof.cpp
	${ENGINE_SRC_DIR}/unitlib/unitlib.cpp
)

if (WIN32)
	list(APPEND TIER0_SRC
		assert_dialog.rc
		memprocessheap.cpp
		platform.cpp
		pme.cpp
		PMELib.cpp
		win32consoleio.cpp
		dlmalloc/malloc.cpp
	)
else()
	list(APPEND TIER0_SRC
		cpu_posix.cpp
		platform_posix.cpp
		pme_posix.cpp
		${ENGINE_SRC_DIR}/tier1/pathmatch.cpp
	)
endif()

add_library(tier0 SHARED ${TIER0_SRC})

if (WIN32)
	target_link_libraries(tier0 ws2_32)
endif()