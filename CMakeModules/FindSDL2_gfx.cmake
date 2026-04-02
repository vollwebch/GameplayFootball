# FindSDL2_gfx.cmake
# Locate SDL2_gfx library (installed via apt-get install libsdl2-gfx-dev)

find_path(SDL2_GFX_INCLUDE_DIR
  NAMES SDL2_gfxPrimitives.h
  PATHS /usr/include/SDL2 /usr/local/include/SDL2
)

find_library(SDL2_GFX_LIBRARY
  NAMES SDL2_gfx
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(SDL2_GFX_INCLUDE_DIRS "${SDL2_GFX_INCLUDE_DIR}")
set(SDL2_GFX_DIRS "${SDL2_GFX_INCLUDE_DIRS}")
set(SDL2_GFX_LIBRARIES "${SDL2_GFX_LIBRARY}")
set(SDL2_GFX_FOUND TRUE)

message(STATUS "FindSDL2_gfx: INCLUDE=${SDL2_GFX_INCLUDE_DIR} LIB=${SDL2_GFX_LIBRARY}")
