# FindSDL2_image.cmake
# Locate SDL2_image library (installed via apt-get install libsdl2-image-dev)

find_path(SDL2_IMAGE_INCLUDE_DIR
  NAMES SDL_image.h
  PATHS /usr/include/SDL2 /usr/local/include/SDL2
)

find_library(SDL2_IMAGE_LIBRARY
  NAMES SDL2_image
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(SDL2_IMAGE_INCLUDE_DIRS "${SDL2_IMAGE_INCLUDE_DIR}")
set(SDL2_IMAGE_DIRS "${SDL2_IMAGE_INCLUDE_DIRS}")
set(SDL2_IMAGE_LIBRARIES "${SDL2_IMAGE_LIBRARY}")
set(SDL2_IMAGE_FOUND TRUE)

message(STATUS "FindSDL2_image: INCLUDE=${SDL2_IMAGE_INCLUDE_DIR} LIB=${SDL2_IMAGE_LIBRARY}")
