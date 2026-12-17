vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO cadsmith/dxfio
    REF "v${VERSION}"
    SHA512 6b44c38583e5ef18fff3863b09710ceabb87c01cebbd811c7bbbecc6fac8b9035cef8154844d3354789a243ff7d389faf40ead9b834e3567b386b913d01be22b
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TESTING=OFF
        -DDXFIO_HARDENING=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/dxfio)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
