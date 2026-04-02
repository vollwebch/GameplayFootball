# FindOpenAL.cmake
# Locate OpenAL library (installed via apt-get install libopenal-dev)

find_path(OPENAL_INCLUDE_DIR
  NAMES AL/al.h
  PATHS /usr/include/AL /usr/include /usr/local/include/AL
)

find_library(OPENAL_LIBRARY
  NAMES openal openal-soft
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(OPENAL_FOUND TRUE)

message(STATUS "FindOpenAL: INCLUDE=${OPENAL_INCLUDE_DIR} LIB=${OPENAL_LIBRARY}")
