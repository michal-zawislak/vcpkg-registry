set(VCPKG_POLICY_CMAKE_HELPER_PORT enabled)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO michal-zawislak/cmake-helpers
    REF "v${VERSION}"
    SHA512 9ae60409fa5728d3c66a41d09025087498f0756c131f1ca68ab403c93ad8e29a320342e78b2cf0220bffc0a33abe097fcb2b61b7fcf880a124ccf19fbe37a7fa
    HEAD_REF 9d8802876f9f59394bcfdba5e862e634587d35e9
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