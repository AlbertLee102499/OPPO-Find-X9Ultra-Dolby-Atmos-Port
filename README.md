# OPPO Find X9 Ultra 杜比全景声移植模块

把 [Andrea-lyz/dolby-pjz110-fix](https://github.com/Andrea-lyz/dolby-pjz110-fix)（一加 13 / PJZ110 的杜比全景声 + 解码器模块）移植到 **OPPO Find X9 Ultra（PMA110 / PMA120）· ColorOS 17 · KernelSU + NoMount**，并附带一套液态玻璃风格的杜比 App 界面。

当前版本：`1.7.0-pma120.8`（同步上游 `1.7.0`，并入 ColorOS 音乐增强 `4.3.0`）。上游原有功能和技术说明见 [README.upstream.md](README.upstream.md)，更新记录见 [CHANGELOG.md](CHANGELOG.md)。

> 原模块作者：科比；PJZ110 修复与增强：Andrea-lyz；Find X9 Ultra 移植与液态玻璃界面：本仓库。

## 功能

**杜比解码和全景声**
- AC4、E-AC3（DD+）全景声解码；耳机空间音频打开时输出 7.1.4，支持头部追踪
- 双声道头部追踪（默认关，在 `config.conf` 里打开后重刷模块）：普通歌曲戴耳机也进空间音频，先经过杜比音效再渲染
- 游戏杜比全景声：按名单放行，扬声器和耳机分别渲染（临时 root 下不生效）
- 可换耳机空间音频的头部模型（HRIR）

**调音**（主页“音效调节”和“高级”页，按场景分别保存）
- **响度平衡五档**：每档都有区别，打开时不再突然变响
- **虚拟低音**（外放）：原厂 / 较强 / 强 / 最强，把喇叭放不出的低频换成听得到的谐波，不削波
- **声场扩展**：外放和耳机各四档，拉开左右声道
- **横屏环绕**（外放，试验）：横拿手机、正对着听时更宽，人声不变
- **耳机空间风格**：清澈 / 标准 / 房间，调耳机虚拟环绕的回声多少

**ColorOS 音乐增强**（并入 [4.3.0](https://github.com/Andrea-lyz/ColorOS-Audio-Policy-Patcher-Enhancer)，Apache-2.0，需要 NoMount）
- 88.2 kHz 起直通，可按播放器指定，带音量补偿
- 让选中的音乐应用用上系统音乐音效和空间音频
- 高精度重采样、Tidal 24 位输出

**使用和维护**
- 液态玻璃界面，可随时切回原版界面
- 模块页面（WebUI）：运行状态、游戏名单、日志，能看到正在放的声音有没有经过杜比和空间音频、核心正在用哪一档
- 在 KernelSU 里检查更新；临时 root 开机后自动生效

## 针对 Find X9 Ultra 的适配和修复

- 系统库补丁按本机重做，安装时逐个校验，不认识的版本不动手；被其他音效模块改过会说出是哪个
- 修复放 7.1.4 时音频服务随机崩溃（原厂 `libswdap.so` 的内存错误）
- 修复 Apple Music、TIDAL 外放全景声没有杜比效果
- 修复游戏外放按耳机方式渲染
- 修复双声道头部追踪开着时，歌曲被系统的全息音频接走，杜比和空间音频都不起作用
- 修复打电话时自动打开空间音频，以及重连耳机后头部追踪失效
- 修复系统更新后杜比 App 闪退
- 缩短开机时间，降低后台耗电

核心补丁的说明在 `patch/patch_libs.py` 和 `patch/swdap_field.c`。调音功能都在电脑上用真实的杜比核心逐档测过，没设过的项目和原厂逐位相同；**虚拟低音的最新改法、横屏环绕、1.7.0-pma120.8 对空间音频的修复还没有真机确认**。

## 液态玻璃界面（glass-app/）

- 液态玻璃底栏：可拖动，往下翻自动收起，按背景明暗反色；材质和高度可调
- 两种风格：液态玻璃 / Apple Music；深色模式可跟随系统
- “音乐”页：ColorOS 音乐增强的全部设置
- AutoEQ：8000 多个耳机配置

玻璃效果用 [Glasmio](https://github.com/NEORUAA/Glasmio)，拖动动画移植自 [Kyant0/AndroidLiquidGlass](https://github.com/Kyant0/AndroidLiquidGlass)（都是 Apache-2.0，已标注出处）；观感参考 [AM++](https://github.com/Zennmn/AM-plus-plus)（未使用其代码）。

## 构建

模块（需要 Python 3、Android NDK/clang，详见上游说明）：

```sh
python3 build.py            # 产物在 dist/
bash tests/simulate.sh      # 安装流程模拟测试
python3 tests/test_swdap.py # 杜比音效核心的内存检查（需要 pip install unicorn）
python3 tests/test_leveler.py # 响度平衡五档的实测（另需 numpy、scipy）
python3 tests/test_wide.py    # 声场扩展、虚拟低音、横屏环绕、空间风格的实测
python3 tests/test_spatial.py # 耳机空间音频开着时，各项调音还起不起作用
python3 tests/test_reroute.py # 打开空间音频时，正在放的歌会不会切过去
```

液态玻璃 App（需要 JDK 21、Android SDK 37、Gradle 9）：

```sh
cd glass-app/proj && gradle assembleRelease
cd .. && python3 tools/sync_fix.py .. base/smali   # 改过 app/src 里的类才需要
python3 tools/package.py proj/app/build/outputs/apk/release/app-release.apk \
    <sfcompose 精简图标目录> base/smali out/LunarisDolby.apk sign/lunaris_glass.p12
```

`package.py` 会把原 App 的类（`base/smali`）和新界面合成一个 APK；签名文件不在仓库里，第一次打包会自动生成新的（和发布版签名不同，覆盖安装前需先卸载）。生成的 APK 放到 `app/out/` 后再构建模块。

## 安装

从 [Releases](../../releases) 下载模块 zip，在 KernelSU 中安装（推荐 NoMount 2.4.0 或更新），重启。用游戏全景声的，重启后在杜比 App 的“高级 → 游戏全景声”里确认游戏在名单里。

## 免责声明

仓库中的 `stock/` 是从 ColorOS 提取、用于校验和打补丁的系统库，`一加13官方c17103杜比全景+解码器_KSU_1.zip` 是原模块底包，版权归杜比、OPPO/一加及原作者所有，仅供研究与个人使用。刷机有风险，请自行备份。

代码部分沿用上游的 [MIT 许可](LICENSE)。
