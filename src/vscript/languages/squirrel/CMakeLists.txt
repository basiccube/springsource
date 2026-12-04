add_compile_definitions(PROTECTED_THINGS_DISABLE)

include_directories(include)
include_directories(sqplus)

# Squirrel
set(SQUIRREL_SRC
	squirrel/sqapi.cpp
	squirrel/sqbaselib.cpp
	squirrel/sqclass.cpp
	squirrel/sqcompiler.cpp
	squirrel/sqdebug.cpp
	squirrel/sqfuncstate.cpp
	squirrel/sqlexer.cpp
	squirrel/sqmem.cpp
	squirrel/sqobject.cpp
	squirrel/sqstate.cpp
	squirrel/sqtable.cpp
	squirrel/sqvm.cpp
	sqdbg/sqrdbg.cpp
	sqdbg/sqdbgserver.cpp
)

add_library(squirrel ${SQUIRREL_SRC})

# Squirrel standard library
set(SQSTDLIB_SRC
	sqstdlib/sqstdaux.cpp
	sqstdlib/sqstdblob.cpp
	sqstdlib/sqstdmath.cpp
	sqstdlib/sqstdrex.cpp
	sqstdlib/sqstdstream.cpp
	sqstdlib/sqstdstring.cpp
)

add_library(sqstdlib ${SQSTDLIB_SRC})

# SqPlus
set(SQPLUS_SRC
	sqplus/SqPlus.cpp
	sqplus/SquirrelBindingsUtils.cpp
	sqplus/SquirrelObject.cpp
	sqplus/SquirrelVM.cpp
)

if (WIN32)
	list(APPEND SQPLUS_SRC
		sqplus/SquirrelBindingsUtilsWin32.cpp
	)
endif()

add_library(sqplus ${SQPLUS_SRC})
target_compile_options(sqplus PUBLIC /EHsc)

# VSquirrel
set(VSQUIRREL_SRC
	vsquirrel/vsquirrel.cpp
)

add_library(vsquirrel ${VSQUIRREL_SRC})
target_link_libraries(vsquirrel
	sqplus
	sqstdlib
	squirrel
	mathlib
)