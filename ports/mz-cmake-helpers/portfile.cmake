set(VCPKG_POLICY_CMAKE_HELPER_PORT enabled)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO michal-zawislak/cmake-helpers
    REF "v${VERSION}"
    SHA512 1f801bcc234d023a74e043967b75dde9df5f797106db745903279ddc11bf36fe38dade8705217d00246e976d2cea4ad8ce3edcd1d9301e79ebffe6b7801a27fc
    HEAD_REF 2b945fec908b41b85b10958baa13c8d64cc58bb1
)

file(GLOB helper_scripts "${SOURCE_PATH}/*.cmake")
if(NOT helper_scripts)
    message(FATAL_ERROR "No *.cmake files found in ${SOURCE_PATH}")
endif()
file(INSTALL ${helper_scripts} DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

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