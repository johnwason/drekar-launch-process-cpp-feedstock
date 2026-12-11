@echo off

cmake -GNinja ^
  %CMAKE_ARGS% ^
  -DBUILD_SHARED_LIBS=ON ^
  -DBUILD_TESTING=OFF ^
  -S . ^
  -B build_dir
if %errorlevel% neq 0 exit 1
cmake --build build_dir --config Release
if %errorlevel% neq 0 exit 1
cmake --build build_dir --config Release --target install
if %errorlevel% neq 0 exit 1
