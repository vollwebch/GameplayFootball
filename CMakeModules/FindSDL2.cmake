# FindSDL2.cmake
# Locate SDL2 library (installed via apt-get install libsdl2-dev)

include(FindPackageHandleStandardArgs)

find_path(SDL2_INCLUDE_DIR
  NAMES SDL.h
  PATHS /usr/include/SDL2 /usr/local/include/SDL2
)

find_library(SDL2_LIBRARY
  NAMES SDL2
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(SDL2_INCLUDE_DIRS "${SDL2_INCLUDE_DIR}")
set(SDL2_LIBRARIES "${SDL2_LIBRARY}")
set(SDL2_FOUND TRUE)

find_package_handle_standard_args(SDL2 DEFAULT_MSG SDL2_LIBRARY SDL2_INCLUDE_DIR)
message(STATUS "FindSDL2: INCLUDE=${SDL2_INCLUDE_DIR} LIB=${SDL2_LIBRARY}")
