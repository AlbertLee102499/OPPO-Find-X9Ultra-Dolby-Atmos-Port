# 索尼 DSEE：补回有损音乐被切掉的高频

取自 Xperia 1 VIII 的 `libsonydseeaudioresampler.so`。索尼的库和参数**不在仓库里**，也不在发布版里；自己从手机提取，放进 `dsee/sony/`（已在 `.gitignore`）：

| 文件 | 手机上的位置 |
| --- | --- |
| `libsonydseeaudioresampler.so` | 找 `/system*/lib64` 里的同名文件 |
| `dsx_param_file.bin`、`DrangeparaAAC128.bin`、`DrangeparaAAC256.bin` | `/product/etc/parameter/` |

只认 `patch_dsee.py` 和 `build.py` 里记着校验值的版本。

```sh
bash dsee/build.sh            # 编译转接库（clang、lld，不用 NDK）；校验值变了要改 build.py 的 DSEE_SHA
python3 tests/test_dsee.py    # 转接库 + 杜比核心 + DSEE 串起来测
python3 build.py --dsee       # 产物 dist/dolby_x9ultra-<版本>-dsee1.zip，不带更新地址
```

## 怎么接的

`libswdapaidl.so`（外壳）→ `libsdsee.so`（转接，`shim.c`）→ 索尼 DSEE → `libswdap.so`（杜比核心）。

- 关着、加载失败、外放、多声道、不是 48 kHz：声音原样交给杜比核心，逐位相同。
- 属性 `debug.mio.dsee`：0 关，1 普通（AAC 128k 参数），2 高码率（AAC 256k 参数）。改了马上生效，中间渐变。
- `rt.c` 提供索尼库要的少数几个系统函数，省得依赖 X9 Ultra 上版本不同的 libutils、libc++。

## 已知的限制

- 声音晚约 75 毫秒（攒一块 1024 帧，加上 DSEE 自己的 2589 帧），系统不知道，看视频、玩游戏会对不上画面。
- 索尼的代码每处理一块会申请、释放两个 16 KB 的临时缓冲，这是它原来的写法。
- 本来就有完整高频的音乐，1 档反而会让 20 kHz 以上少约 5 dB，所以无损音乐不用开。
- 还没有在真机上确认过声音、耗电和发热。
