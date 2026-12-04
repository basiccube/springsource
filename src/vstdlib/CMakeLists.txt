add_compile_definitions(VSTDLIB_DLL_EXPORT)

set(VSTDLIB_SRC
	coroutine.cpp
	cvar.cpp
	jobthread.cpp
	keyvaluessystem.cpp
	random.cpp
	vcover.cpp
	eventsystem.cpp
	vstrtools.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND VSTDLIB_SRC
		processutils.cpp
	)
else()
	list(APPEND VSTDLIB_SRC
		processutils_posix.cpp
	)
endif()

add_library(vstdlib SHARED ${VSTDLIB_SRC})