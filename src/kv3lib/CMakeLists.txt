add_library(kv3lib
	keyvalues3.cpp
	keyvalues3_oldschematext.cpp
	keyvalues3_textreader.cpp
	keyvalues3_textwriter.cpp
	keyvalues3_binaryreader.cpp
	keyvalues3_binarywriter.cpp
	keyvalues3_kv1textreader.cpp
	keyvalues3_kv1textwriter.cpp
	
	kv3transfer.cpp
	kv3schemahelpers.cpp
	kv3format_manager.cpp
	kv3formats.cpp
	
	# Source 2 KV3 Dependencies
	blockcompress.cpp
	utltokenizer.cpp
)