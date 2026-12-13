#!/bin/sh

# TODO: Check DLLVM_ENABLE_LIBCXX
set --
if [ "$PACKIT_OS" = "mac" ]; then
    # `roundevenf` doesn't exist on macOS, so skip tests that use it. Source: https://www.gnu.org/software//gnulib/manual/html_node/roundevenf.html
    # Skip `skip-unsupported-instructions-none-remain.s` and `unsupported-instruction.s` tests, because they don't match the expected string output exactly.
    SDK=$(xcrun --show-sdk-path)
    set -- "$@" \
        -DLLVM_CREATE_XCODE_TOOLCHAIN=OFF \
        -DLLVM_ENABLE_LIBCXX=ON \
        -DLLVM_VERSIONED_DYLIB_NAME_ON_DARWIN=OFF \
        -DLLVM_UNVERSIONED_LIBCLANG_ON_DARWIN=ON \
        -DLLVM_UNVERSIONED_LIBLTO_ON_DARWIN=ON \
        -DCMAKE_BUILD_RPATH="$PACKIT_PACKAGE_DEPENDENCIES_PATH/zstd/lib" \
        -DCMAKE_OSX_SYSROOT="$SDK" \
        -DLLVM_LIT_ARGS="--filter-out='ExecutionEngine/Interpreter/intrinsics.ll|tools/llvm-mca/X86/BtVer2/skip-unsupported-instructions-none-remain.s|tools/llvm-mca/X86/BtVer2/unsupported-instruction.s'"
elif [ "$PACKIT_OS" = "linux" ]; then
    set -- "$@" \
        -DLLVM_ENABLE_LIBCXX=OFF \
        -DLLVM_USE_PERF=ON
fi

# TODO: Look at sphinx for docs, because we don't have sphinx
# TODO: Check DLLVM_USE_RELATIVE_PATHS_IN_FILES
cmake -S llvm -B build -DCMAKE_INSTALL_PREFIX="$PACKIT_PACKAGE_PATH" \
    -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_ENABLE_LTO=ON \
    -DLLVM_ABI_BREAKING_CHECKS=FORCE_OFF \
    -DLLVM_BUILD_DOCS=ON \
    -DLLVM_BUILD_LLVM_DYLIB=ON \
    -DLLVM_BUILD_TESTS=ON \
    -DLLVM_INCLUDE_TESTS=ON \
    -DLLVM_ENABLE_FFI=ON \
    -DLLVM_ENABLE_LIBEDIT=ON \
    -DLLVM_ENABLE_RTTI=ON \
    -DLLVM_INCLUDE_BENCHMARKS=OFF \
    -DLLVM_INSTALL_UTILS=ON \
    -DLLVM_LINK_LLVM_DYLIB=ON \
    -DLLVM_OPTIMIZED_TABLEGEN=ON \
    -DLLVM_USE_RELATIVE_PATHS_IN_FILES=ON \
    -DLLVM_ENABLE_ZLIB=FORCE_ON \
    -DLLVM_ENABLE_ZSTD=FORCE_ON \
    "$@"

cmake --build build --config Release

if [ "$PACKIT_EXECUTE_BUILD_TEST" = "1" ]; then
    make -C build check-llvm -j1
    make -C build check-llvm-unit -j1
fi

cmake --install build --config Release
