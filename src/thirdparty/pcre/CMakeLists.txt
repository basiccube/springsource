add_compile_definitions(
	COMPILE_PCRE8
	PCRE_STATIC
	HAVE_CONFIG_H
)

include_directories(.)

set(PCRE_SRC
	pcre_byte_order.c
	pcre_chartables.c
	pcre_compile.c
	pcre_config.c
	pcre_dfa_exec.c
	pcre_exec.c
	pcre_fullinfo.c
	pcre_get.c
	pcre_globals.c
	pcre_jit_compile.c
	pcre_maketables.c
	pcre_newline.c
	pcre_ord2utf8.c
	pcre_refcount.c
	pcre_string_utils.c
	pcre_study.c
	pcre_tables.c
	pcre_ucd.c
	pcre_valid_utf8.c
	pcre_version.c
	pcre_xclass.c
)

add_library(pcre ${PCRE_SRC})

set(PCRECPP_SRC
	pcrecpp.cc
	pcre_scanner.cc
	pcre_stringpiece.cc
)

add_library(pcrecpp ${PCRECPP_SRC})
target_link_libraries(pcrecpp pcre)