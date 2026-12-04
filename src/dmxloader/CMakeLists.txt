add_compile_definitions(DMXLOADER_LIB)

add_library(dmxloader
	dmxattribute.cpp
	dmxelement.cpp
	dmxloader.cpp
	dmxloadertext.cpp
	dmxserializationdictionary.cpp
	utlsoacontainer_serialization.cpp
)