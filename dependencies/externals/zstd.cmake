include_guard(GLOBAL)
include(ExternalProj)

get_ep_url(ZSTD_URL https://github.com/facebook/zstd/releases/download/v1.5.7/zstd-1.5.7.tar.gz zstd)
add_external_project(zstd_proj
    URL               ${ZSTD_URL}
    URL_HASH          SHA256=eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3
    SOURCE_SUBDIR     build/cmake
    CMAKE_ARGS
        -DZSTD_BUILD_SHARED=OFF
        -DZSTD_BUILD_STATIC=ON
        -DZSTD_BUILD_PROGRAMS=OFF
        -DZSTD_BUILD_TESTS=OFF
        -DZSTD_LEGACY_SUPPORT=OFF
    STATIC_LIBRARIES
        zstd
)

# zstd's multithreaded compression uses pthreads.
find_package(Threads REQUIRED)
target_link_libraries(zstd INTERFACE Threads::Threads)

if (NOT WIN32 AND NOT APPLE)
    # Don't export zstd from the shared libraries it's linked into.
    target_link_options(zstd INTERFACE "LINKER:--exclude-libs,libzstd.a")
endif()
