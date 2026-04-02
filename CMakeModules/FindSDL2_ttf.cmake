# FindSDL2_ttf.cmake
# Locate SDL2_ttf library (installed via apt-get install libsdl2-ttf-dev)

find_path(SDL2_TTF_INCLUDE_DIR
  NAMES SDL_ttf.h
  PATHS /usr/include/SDL2 /usr/local/include/SDL2
)

find_library(SDL2_TTF_LIBRARY
  NAMES SDL2_ttf
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(SDL2_TTF_INCLUDE_DIRS "${SDL2_TTF_INCLUDE_DIR}")
set(SDL2_TTF_DIRS "${SDL2_TTF_INCLUDE_DIRS}")
set(SDL2_TTF_LIBRARIES "${SDL2_TTF_LIBRARY}")
set(SDL2_TTF_FOUND TRUE)

message(STATUS "FindSDL2_ttf: INCLUDE=${SDL2_TTF_INCLUDE_DIR} LIB=${SDL2_TTF_LIBRARY}")
