if (WIN32)
	add_compile_options(/EHa)
	add_link_options(/LARGEADDRESSAWARE)
endif()

add_executable(hammer
	main.cpp
	hammer_launcher.rc
)

target_link_libraries(hammer appframework)
set_exe_entry(hammer)