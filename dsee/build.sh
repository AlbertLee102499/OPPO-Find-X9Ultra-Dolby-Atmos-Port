#!/bin/bash
# 编译转接库 libsdsee.so（rt.c + shim.c）-> out/libsdsee.so。不需要 NDK 的头文件，要 clang 和 ld.lld；
# 只依赖 libc / libdl / liblog，用空壳库链接。
set -e
cd "$(dirname "$0")"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; mkdir -p out
F="--target=aarch64-linux-android30 -fuse-ld=lld -nostdlib -fPIC -shared -Wl,-z,max-page-size=16384 -Wl,--build-id=none"
stub() { n=$1; shift; for s; do echo ".globl $s; .type $s,%function; $s: ret"; done > "$T/$n.S"; clang $F "$T/$n.S" -Wl,-soname,$n.so -o "$T/$n.so"; }
stub libc malloc free calloc memcpy memset memmove pthread_create pthread_detach pthread_mutex_lock pthread_mutex_unlock __system_property_find __system_property_read_callback __system_property_wait usleep clock_gettime strtol
stub libdl dlopen dlsym dlerror
stub liblog __android_log_print
SRC=rt.c; [ -e shim.c ] && SRC="rt.c shim.c"
clang $F -O2 -ffreestanding -fvisibility=hidden -fno-stack-protector -mno-outline-atomics -fno-asynchronous-unwind-tables -fno-math-errno -Wall -Wextra -Werror \
  $SRC -o out/libsdsee.so -Wl,-soname,libsdsee.so -Wl,-z,now -Wl,--no-undefined -Wl,--hash-style=gnu -Wl,-s "$T/libc.so" "$T/libdl.so" "$T/liblog.so"
sha256sum out/libsdsee.so; stat -c '%s 字节' out/libsdsee.so
