vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO caolanm/libwmf
    REF "v${VERSION}"
    SHA512 5f2068e89eb3998acd40a7d7272f2bba7d8366b1bf647ba10a4415cca2229ae5d8175140e49ea232c7e16887c64e9129df9f0effd045bf96887f2eada4e10992
    HEAD_REF master
    PATCHES
        0001-configure-Fix-lm-being-wrongly-used-on-Windows.patch
        0002-src-Fix-check-for-unistd.h-on-Windows.patch
        0003-configure-src-Add-.def-files-for-MSVC-support.patch
        0004-configure-Use-zlib-and-libpng-from-vcpkg.patch
)

string(COMPARE EQUAL "${VCPKG_LIBRARY_LINKAGE}" "dynamic" ENABLE_SHARED)
string(COMPARE EQUAL "${VCPKG_LIBRARY_LINKAGE}" "static" ENABLE_STATIC)

set(ZLIB_RELEASE "z")
set(ZLIB_DEBUG "z")
if(VCPKG_TARGET_IS_WINDOWS)
    set(ZLIB_RELEASE "zlib")
    set(ZLIB_DEBUG "zlibd")
endif()

set(PNG_RELEASE "png16")
set(PNG_DEBUG "png16d")
if(VCPKG_TARGET_IS_WINDOWS)
    set(PNG_RELEASE "libpng16")
    set(PNG_DEBUG "libpng16d")
endif()

vcpkg_configure_make(
    SOURCE_PATH "${SOURCE_PATH}"
    AUTOCONFIG
    OPTIONS
        --enable-shared=${ENABLE_SHARED}
        --enable-static=${ENABLE_STATIC}
        --without-x
    OPTIONS_RELEASE
        "Z_LIB=${ZLIB_RELEASE}"
        "PNG_LIB=${PNG_RELEASE}"
    OPTIONS_DEBUG
        "Z_LIB=${ZLIB_DEBUG}"
        "PNG_LIB=${PNG_DEBUG}"
)

# needed by libwmf-fontmap
set(VCPKG_POLICY_SKIP_ABSOLUTE_PATHS_CHECK enabled)

vcpkg_install_make()

vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")
