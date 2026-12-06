add_library(swig_datamodel_lib_python
	dmattribute_extend.cpp
	datamodel_lib.cpp
	datamodel_lib_movieobjects_only.cpp
	matsyswin.cpp
	dmxmatsyswin.cpp
)

target_link_libraries(swig_datamodel_lib_python
	datamodel
)