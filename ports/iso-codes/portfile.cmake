# data-only port
set(VCPKG_BUILD_TYPE release)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_download_distfile(ARCHIVE
    URLS "https://deb.debian.org/debian/pool/main/i/iso-codes/iso-codes_${VERSION}.orig.tar.xz"
    FILENAME "iso-codes-${VERSION}.tar.xz"
    SHA512 30a334635df8273ecb154532a68ee6b9a7ce4c13987e05ed68a5807bab66e84ba6db3e3e5b7ad6ad752471bf7ebf43590ee20cb6e9c890e05b1d081d2ea9dad7
)

vcpkg_extract_source_archive(
    SOURCE_PATH
    ARCHIVE "${ARCHIVE}"
)

vcpkg_add_to_path("${CURRENT_HOST_INSTALLED_DIR}/tools/gettext/bin")

vcpkg_configure_meson(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_install_meson()

vcpkg_fixup_pkgconfig()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSES/LGPL-2.1-or-later.txt")
