add_compile_definitions(BLOBULATOR_LIB)
include_directories(${ENGINE_SRC_DIR}/game/client)

set(BLOBULATOR_UTIL_SRC
	util/constants.cpp
	util/fasttrunc.cpp
)

set(BLOBULATOR_IMPLICIT_SRC
	implicit/impparticle.cpp
	implicit/hashparticlecache.cpp
	implicit/hashrenderer.cpp
	implicit/imptiler.cpp
	implicit/imprenderer.cpp
	implicit/infhashparticlecache.cpp
	implicit/infhashrenderer.cpp
	implicit/mcparticlecache.cpp
	implicit/mcrenderer.cpp
	implicit/projectingparticlecache.cpp
	implicit/volumetricparticlecache.cpp
	implicit/sideprojectingparticlecache.cpp
	implicit/sweeprenderer.cpp
	implicit/volumetricsweeprenderer.cpp
	implicit/syncro.cpp
	implicit/userfunctions.cpp
)

set(BLOBULATOR_BUCKETIMPL_SRC
	bucket_implementation/cbucket_blob_renderer.cpp
)

set(BLOBULATOR_SECTIONIMPL_SRC
	section_implementation/csection_blob_renderer.cpp
	section_implementation/cjob_cache.cpp
	section_implementation/cfragmented_vertex_buffer.cpp
	section_implementation/cthread_data.cpp
)

set(BLOBULATOR_JOBIMPL_SRC
	job_implementation/job_csection_blob_renderer.cpp
	job_implementation/job_cjob_cache.cpp
	job_implementation/job_cfragmented_vertex_buffer.cpp
	job_implementation/job_cthread_data.cpp
	job_implementation/job_csection.cpp
)

set(BLOBULATOR_LIGHTBUCKETIMPL_SRC
	light_bucket_implementation/light_csection_blob_renderer.cpp
	light_bucket_implementation/light_cjob_cache.cpp
	light_bucket_implementation/light_cfragmented_vertex_buffer.cpp
	light_bucket_implementation/light_cthread_data.cpp
	light_bucket_implementation/light_csection.cpp
)

set(BLOBULATOR_PHYSICS_SRC
	physics/physparticle.cpp
	physics/physparticlecache.cpp
	physics/phystiler.cpp
)

set(BLOBULATOR_VERTEXBUFFERS_SRC
	vertexbuffers/indextristripvertexbuffer.cpp
	vertexbuffers/indextrivertexbuffer.cpp
	vertexbuffers/localbuffer.cpp
	vertexbuffers/mtindextrivertexbuffer.cpp
	vertexbuffers/sortedindextrivertexbuffer.cpp
	vertexbuffers/tristripvertexbuffer.cpp
)

set(BLOBULATOR_COMMON_SRC
	common/blobrender.cpp
)

add_library(blobulator
	${BLOBULATOR_UTIL_SRC}
	${BLOBULATOR_IMPLICIT_SRC}
	${BLOBULATOR_BUCKETIMPL_SRC}
	${BLOBULATOR_SECTIONIMPL_SRC}
	${BLOBULATOR_JOBIMPL_SRC}
	${BLOBULATOR_LIGHTBUCKETIMPL_SRC}
	${BLOBULATOR_PHYSICS_SRC}
	${BLOBULATOR_VERTEXBUFFERS_SRC}
	${BLOBULATOR_COMMON_SRC}
)