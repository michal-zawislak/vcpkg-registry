set(VCPKG_POLICY_CMAKE_HELPER_PORT enabled)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO michal-zawislak/cmake-helpers
    REF "v${VERSION}"
    SHA512 147f6c8aa66fcfeb78bebb09757059a6dd49c87f04e9be3bc89ea70356483d0f14a2a22239988074fe6a37a4aaeaf83eddaba74b60f72ce76c57f94cbb056655
    HEAD_REF 1c68c15b48281fa13bb7f4f4482d259fb852be78
)

file(GLOB helper_files "${SOURCE_PATH}/*.cmake" "${SOURCE_PATH}/*.css" "${SOURCE_PATH}/*.in")
if(NOT helper_files)
    message(FATAL_ERROR "No helper files found in ${SOURCE_PATH}")
endif()
file(INSTALL ${helper_files} DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

file(WRITE "${CURRENT_PACKAGES_DIR}/share/${PORT}/${PORT}-config.cmake" [=[
include_guard(GLOBAL)
file(GLOB _mz_helper_scripts "${CMAKE_CURRENT_LIST_DIR}/*.cmake")
foreach(_script IN LISTS _mz_helper_scripts)
  if(NOT _script MATCHES "-config\\.cmake$")
    include("${_script}")
  endif()
endforeach()
unset(_mz_helper_scripts)
set(mz-cmake-helpers_FOUND TRUE)
]=])

file(WRITE "${CURRENT_PACKAGES_DIR}/share/${PORT}/vcpkg-port-config.cmake" "...")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")