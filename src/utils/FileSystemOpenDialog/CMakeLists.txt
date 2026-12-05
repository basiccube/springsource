add_compile_definitions(
	NO_MEMOVERRIDE_NEW_DELETE
	NO_WARN_MBCS_MFC_DEPRECATION
)

add_library(FileSystemOpenDialog SHARED
	FileDialogApp.cpp
	FileSystemOpenDlg.cpp
	FileSystemOpenDialog.rc
	res/SteamFileDialog.rc2
	StdAfx.cpp
	${ENGINE_MEMOVERRIDE}
)

target_link_libraries(FileSystemOpenDialog jpeglib)