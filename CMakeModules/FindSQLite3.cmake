# FindSQLite3.cmake
# Locate SQLite3 library (installed via apt-get install libsqlite3-dev)

find_path(SQLite3_INCLUDE_DIRS
  NAMES sqlite3.h
  PATHS /usr/include /usr/local/include
)

find_library(SQLite3_LIBRARIES
  NAMES sqlite3
  PATHS /usr/lib/x86_64-linux-gnu /usr/lib/aarch64-linux-gnu /usr/local/lib
)

set(SQLite3_FOUND TRUE)

if(NOT TARGET SQLite::SQLite3)
  add_library(SQLite::SQLite3 UNKNOWN IMPORTED)
  set_target_properties(SQLite::SQLite3 PROPERTIES
    IMPORTED_LOCATION "${SQLite3_LIBRARIES}"
    INTERFACE_INCLUDE_DIRECTORIES "${SQLite3_INCLUDE_DIRS}")
endif()

message(STATUS "FindSQLite3: INCLUDE=${SQLite3_INCLUDE_DIRS} LIB=${SQLite3_LIBRARIES}")
