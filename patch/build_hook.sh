#!/bin/bash
# 编译补丁代码：hook.c、hook_dms.c、hook_ac4.c、hook_gdp.c、nuplayer.S、swdap.S、swdap_wide.S、swdap_field.c、hook_ddp.S -> out/*.bin
set -e
cd "$(dirname "$0")"
if [ -n "$NDK_BIN" ]; then
  B="$NDK_BIN"
elif [ -n "$ANDROID_NDK_HOME" ]; then
  B=$(echo "$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin | awk '{print $1}')
elif [ -n "$ANDROID_NDK_ROOT" ]; then
  B=$(echo "$ANDROID_NDK_ROOT"/toolchains/llvm/prebuilt/*/bin | awk '{print $1}')
else
  B=/f/sdk/android/ndk/29.0.14206865/toolchains/llvm/prebuilt/windows-x86_64/bin
fi
EXE=; [ -x "$B/clang.exe" ] && EXE=.exe
mkdir -p out
for h in hook hook_dms hook_ac4 hook_gdp; do
  X=; [ $h != hook ] && X=-mgeneral-regs-only   # 只用普通指令，便于核对
  OPT=-O2; [ $h = hook_ac4 ] && OPT=-Oz
  "$B/clang$EXE" --target=aarch64-linux-android30 $OPT -fPIC -ffreestanding -fno-builtin -fno-stack-protector \
    -fno-jump-tables -mbranch-protection=none -mno-outline-atomics -fno-asynchronous-unwind-tables -fno-unwind-tables \
    -ffunction-sections -Wall -Wextra -Werror $X -c $h.c -o out/$h.o
  "$B/ld.lld$EXE" -T $h.ld -nostdlib -static --no-dynamic-linker out/$h.o -o out/$h.elf
  "$B/llvm-objcopy$EXE" -O binary --only-section=.text out/$h.elf out/$h.bin
  echo "$h 剩余重定位：$("$B/llvm-readelf$EXE" -r out/$h.elf | grep -c R_AARCH64 || true)"
  "$B/llvm-readelf$EXE" -SW out/$h.elf | grep -E '\.(text|data|bss|rodata|got)' || true
  sha256sum out/$h.bin; stat -c '%s 字节' out/$h.bin
done
for h in nuplayer swdap hook_ddp; do
  "$B/clang$EXE" --target=aarch64-linux-android30 -c $h.S -o out/$h.o
  "$B/ld.lld$EXE" -T $h.ld -nostdlib -static --no-dynamic-linker out/$h.o -o out/$h.elf
  "$B/llvm-objcopy$EXE" -O binary --only-section=.text out/$h.elf out/$h.bin
  sha256sum out/$h.bin; stat -c '%s 字节' out/$h.bin
done
# swdap_wide.S + swdap_field.c：三段代码拼成一个文件，开头是前两段的长度（各 4 字节）
h=swdap_wide
"$B/clang$EXE" --target=aarch64-linux-android30 -O2 -fPIC -ffreestanding -fno-builtin -fno-stack-protector -fno-jump-tables \
  -mbranch-protection=none -mno-outline-atomics -fno-asynchronous-unwind-tables -fno-unwind-tables -fvisibility=hidden \
  -fno-math-errno -fno-unroll-loops -fno-vectorize -fno-slp-vectorize -Wall -Wextra -Werror -c swdap_field.c -o out/swdap_field.o   # 展开循环会放不下
"$B/clang$EXE" --target=aarch64-linux-android30 -c $h.S -o out/$h.o
"$B/ld.lld$EXE" -T $h.ld -nostdlib -static --no-dynamic-linker out/$h.o out/swdap_field.o -o out/$h.elf
for s in wide param field; do "$B/llvm-objcopy$EXE" -O binary --only-section=.$s out/$h.elf out/$h.$s; done
python3 -c "import struct; a, b, c = (open('out/$h.' + s, 'rb').read() for s in ('wide', 'param', 'field')); open('out/$h.bin', 'wb').write(struct.pack('<II', len(a), len(b)) + a + b + c)"
sha256sum out/$h.bin; stat -c '%s 字节' out/$h.bin
