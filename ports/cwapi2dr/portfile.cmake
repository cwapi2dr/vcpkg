set(VCPKG_BUILD_TYPE release) # header-only

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO cwapi2dr/cwapi2drcpp
    REF d115369ced7930e18ce4af80b4b0f902e0ccecc4
    SHA512 d6e1deb844d1da81b647b6e93fe8ab01fc5cf6efbd12564ecac72ebbeaf381aef22aa9b0f2bed7003b051ed1e7c203420e90bb4ca2f2bd7448bd6c303476f55b
    HEAD_REF main
)

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(CONFIG_PATH share/cmake/CwAPI2DR)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
