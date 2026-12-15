@echo on
cd rust
cargo-bundle-licenses --format yaml --output ..\THIRDPARTY.yml
if errorlevel 1 exit /b 1
cargo rustc --locked --release -p fsspec_data_capi --features shared-fs --target-dir target --lib -- -L "native=%LIBRARY_LIB%" -l dylib=fsspec
if errorlevel 1 exit /b 1
if not exist "%LIBRARY_BIN%" mkdir "%LIBRARY_BIN%"
if not exist "%LIBRARY_LIB%" mkdir "%LIBRARY_LIB%"
if not exist "%LIBRARY_INC%" mkdir "%LIBRARY_INC%"
copy /Y "target\%CARGO_BUILD_TARGET%\release\fsspec_data.dll" "%LIBRARY_BIN%\fsspec_data.dll" || exit /b 1
copy /Y "target\%CARGO_BUILD_TARGET%\release\fsspec_data.dll.lib" "%LIBRARY_LIB%\fsspec_data.lib" || exit /b 1
copy /Y "include\fsspec_data.h" "%LIBRARY_INC%\fsspec_data.h" || exit /b 1
