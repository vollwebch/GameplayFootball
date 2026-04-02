# FindOpenGL.cmake
# Locate OpenGL library (installed via apt-get install libgl1-mesa-dev)

find_path(OPENGL_INCLUDE_DIR
  NAMES GL/gl.h
  PATHS /usr/include /usr/local/include
)

find_library(OPENGL_gl_LIBRARY
  NAMES GL
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(OPENGL_LIBRARIES "${OPENGL_gl_LIBRARY}")
set(OPENGL_FOUND TRUE)

message(STATUS "FindOpenGL: INCLUDE=${OPENGL_INCLUDE_DIR} LIB=${OPENGL_gl_LIBRARY}")
