add_compile_definitions(
	NO_STRING_T
	PROTECTED_THINGS_ENABLE
	VERSION_SAFE_STEAM_API_INTERFACES
)

set(INPUTSYSTEM_SRC
	inputstacksystem.cpp
	inputsystem.cpp
	steamcontroller.cpp
	key_translation.cpp
	${ENGINE_OVERRIDE}
)

if (WIN32)
	list(APPEND INPUTSYSTEM_SRC
		joystick.cpp
		xcontroller.cpp
	)
else()
	list(APPEND INPUTSYSTEM_SRC
		joystick_linux.cpp
	)
endif()

add_library(inputsystem SHARED ${INPUTSYSTEM_SRC})

target_link_libraries(inputsystem
	steam_api
	mathlib
	tier2
)

if (WIN32)
	target_link_libraries(inputsystem
		winmm
		imm32
	)
endif()