# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/nix/store/9hd7qlbpsm8gzk041p1256y6x4ggzp8w-esp-idf-v5.5.2/components/bootloader/subproject")
  file(MAKE_DIRECTORY "/nix/store/9hd7qlbpsm8gzk041p1256y6x4ggzp8w-esp-idf-v5.5.2/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader"
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix"
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/tmp"
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/src/bootloader-stamp"
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/src"
  "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/stateless/code/ssh/sticky-multimedia/dashboard/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
