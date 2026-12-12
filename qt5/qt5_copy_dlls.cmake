# Copy everything needed for Qt 5

# Copy main DLLs
add_custom_target(qt5_copy_dlls ALL)
add_custom_command(
	TARGET qt5_copy_dlls POST_BUILD
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Core.dll ${ENGINE_BIN_PATH}
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Gui.dll ${ENGINE_BIN_PATH}
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Help.dll ${ENGINE_BIN_PATH}
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Multimedia.dll ${ENGINE_BIN_PATH}
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Network.dll ${ENGINE_BIN_PATH}
	COMMAND ${CMAKE_COMMAND} -E copy ${QT5_BIN_PATH}/Qt5Widgets.dll ${ENGINE_BIN_PATH}
)

# Copy plugins
add_custom_target(qt5_copy_plugins ALL)
add_custom_command(
	TARGET qt5_copy_plugins POST_BUILD
	COMMAND ${CMAKE_COMMAND} -E copy_directory ${QT5_PATH}/plugins ${ENGINE_BIN_PATH}/plugins
)