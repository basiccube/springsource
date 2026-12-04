add_compile_definitions(DATAMODEL_LIB)

add_library(datamodel
	clipboardmanager.cpp
	datamodel.cpp
	dependencygraph.cpp
	dmattribute.cpp
	dmconnect.cpp
	dmelement.cpp
	dmelementdictionary.cpp
	dmelementfactoryhelper.cpp
	dmelementframework.cpp
	dmserializerbinary.cpp
	dmserializerkeyvalues.cpp
	dmserializerkeyvalues2.cpp
	undomanager.cpp
)