set(VCPKG_POLICY_CMAKE_HELPER_PORT enabled)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO michal-zawislak/cmake-helpers
    REF "v${VERSION}"
    SHA512 6f5071a398f3c6990e3eff093c72bde21d0ca5ae1497c09af376696fba1dbd76d0934cab8174bd9d28b91ea42fa5707758e8111d6bdf602bbd6bab81658d77b8
    HEAD_REF main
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