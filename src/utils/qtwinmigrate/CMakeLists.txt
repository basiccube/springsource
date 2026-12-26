include(${QT5_PATH}/qt5_base.cmake)

add_compile_definitions(
	QTWINMIGRATE_WITHMFC
	QT_QTWINMIGRATE_EXPORT
)

add_library(qtwinmigrate SHARED
	qmfcapp.cpp
	qwinhost.cpp
	qwinwidget.cpp
)

target_link_libraries(qtwinmigrate
	Qt5Widgets
	Qt5Gui
	Qt5Core
)