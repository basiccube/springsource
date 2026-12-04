add_library(matsys_controls
	assetpicker.cpp
	baseassetpicker.cpp
	colorpickerpanel.cpp
	curveeditorpanel.cpp
	gamefiletreeview.cpp
	manipulator.cpp
	matsyscontrols.cpp
	mdlpanel.cpp
	mdlpicker.cpp
	mdlsequencepicker.cpp
	particlepicker.cpp
	picker.cpp
	potterywheelpanel.cpp
	proceduraltexturepanel.cpp
	QCGenerator.cpp
	sequencepicker.cpp
	sheetsequencepanel.cpp
	tgapicker.cpp
	tgapreviewpanel.cpp
	vmtpicker.cpp
	vmtpreviewpanel.cpp
	vtfpicker.cpp
	vtfpreviewpanel.cpp
	vmtpanel.cpp
)

if (WIN32)
	target_link_libraries(matsys_controls bitmap)
endif()