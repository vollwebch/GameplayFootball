set(SQLite3_INCLUDE_DIRS "/usr/include")
set(SQLite3_LIBRARIES "/home/z/my_boost/usr/lib/x86_64-linux-gnu/libsqlite3.so")
set(SQLite3_FOUND TRUE)
if(NOT TARGET SQLite::SQLite3)
  add_library(SQLite::SQLite3 UNKNOWN IMPORTED)
  set_target_properties(SQLite::SQLite3 PROPERTIES
    IMPORTED_LOCATION "${SQLite3_LIBRARIES}"
    INTERFACE_INCLUDE_DIRECTORIES "${SQLite3_INCLUDE_DIRS}")
endif()
message(STATUS "FindSQLite3: Using hardcoded paths")
