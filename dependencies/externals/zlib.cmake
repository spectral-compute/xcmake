include_guard(GLOBAL)
include(ExternalProj)

# On Windows, we need _CRT_DECLARE_NONSTDC_NAMES, and zlib names its static library libzs for an MSVC-style compiler.
set(LIB_NAME z)
if (WIN32)
    set(LIB_NAME libzs)
    set(COMPILE_OPTIONS -D_CRT_DECLARE_NONSTDC_NAMES)
endif()

get_ep_url(ZLIB_URL https://github.com/madler/zlib/releases/download/v1.4/zlib-1.4.tar.xz zlib)
add_external_project(zlib_proj
    URL               ${ZLIB_URL}
    URL_HASH          SHA256=4f11c512053d7bab8d9e9b89bde3575add3e4c50a383b42ef6cb837035fc5a7c
    CMAKE_ARGS
        -DZLIB_BUILD_SHARED=OFF
        -DZLIB_BUILD_STATIC=ON
        -DZLIB_BUILD_TESTING=OFF
        -DCMAKE_POSITION_INDEPENDENT_CODE=ON
    C_FLAGS "${COMPILE_OPTIONS} -Wno-deprecated-non-prototype"
    STATIC_LIBRARIES
        ${LIB_NAME}
)

if (WIN32)
    add_library(z ALIAS ${LIB_NAME})
elseif (NOT APPLE)
    # Don't export zlib from the shared libraries it's linked into.
    target_link_options(z INTERFACE "LINKER:--exclude-libs,libz.a")
endif()
