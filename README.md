# OPPO Find X9 Ultra 杜比全景声

给 **OPPO Find X9 Ultra（PMA110 / PMA120）· ColorOS 17 · KernelSU** 用的杜比模块：全景声解码、杜比音效、液态玻璃界面的 App，并入 ColorOS 音乐增强。

当前版本：`2.2.2`，更新记录见 [CHANGELOG.md](CHANGELOG.md)。从 2.0.0 起，本项目独立更新，版本号自己编；1.7.0 及以前跟随 [dolby-pjz110-fix](https://github.com/Andrea-lyz/dolby-pjz110-fix)，来源见[最后一节](#来源和许可)。

## 功能

**杜比解码和全景声**
- AC4、E-AC3（DD+）全景声解码；耳机空间音频打开时输出 7.1.4，支持头部追踪
- 双声道头部追踪（默认关，在杜比 App → 高级里打开后重启）：普通歌曲戴耳机也进空间音频，先经过杜比音效再渲染
- 游戏杜比全景声：按名单放行，扬声器和耳机分别渲染（临时 root 下不生效）
- 可换耳机空间音频的头部模型（HRIR）
- 可换耳机空间音频的声场：原厂 / 清晰 / 宽阔 / 影院

**调音**（App 主页，按场景分别保存）
- **响度平衡五档**：每档都有区别，打开时不会突然变响
- **虚拟低音**（外放）：原厂 / 较强 / 强 / 最强，把喇叭放不出的低频换成听得到的谐波，不削波
- **虚拟环绕**，外放和耳机分开设置；耳机可选**空间风格**：清澈 / 标准 / 房间
- **声场扩展**：外放和耳机各四档，拉开左右声道
- **横屏环绕**（外放，试验）：横拿手机、正对着听时更宽，人声不变
- 低音、高音、中音、对白增强，智能均衡器；图形均衡器 10 / 15 / 20 段，AutoEQ 有 8000 多个耳机配置；可导入 ViPER 的 .vdc 文件

**ColorOS 音乐增强**（[4.3.0](https://github.com/Andrea-lyz/ColorOS-Audio-Policy-Patcher-Enhancer)）
- 88.2 kHz 起直通，可按播放器指定，带音量补偿
- 让选中的音乐应用用上系统音乐音效和空间音频
- 高精度重采样、Tidal 24 位输出

**App 和模块页面**
- 按苹果《人机界面指南》设计的液态玻璃界面：主页的声场图按当前设置画出声音从哪几个方向来；每个场景有自己的颜色；深色模式、大字号、读屏都照顾到。另有 Apple Music 风格；能用自己的图片当背景，可以缩放、旋转、裁切；也能随时切回原版界面
- 模块页面（KernelSU 的 WebUI）：运行状态、游戏名单、日志，能看到正在放的声音有没有经过杜比和空间音频、核心正在用哪一档，还有 App 界面的掉帧统计
- 装 App 时直接编译成本机代码，更新后不用等系统慢慢优化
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

核心补丁的说明在 `patch/patch_libs.py` 和 `patch/swdap_field.c`，解码、头部追踪等更早的技术说明在 [README.upstream.md](README.upstream.md)。调音功能都在电脑上用真实的杜比核心逐档测过，没设过的项目和原厂逐位相同。

**还没有真机确认的**：2.0.1 的流畅度改进、虚拟低音的最新改法、横屏环绕、双声道头部追踪的修复；2.2.0 的空间音频声场；2.2.1 的外放空间音频自动关回去、没有杜比时不闪退。

## 安装和更新

从 [Releases](../../releases) 下载模块 zip，在 KernelSU 里安装，重启。要先装一个元模块：NoMount、meta-overlayfs、Hybrid Mount、Magic Mount、Mountify 等都可以，推荐 NoMount 2.4.0 或更新（不留挂载，文件只给系统进程看）。以后换了元模块，要重新安装一次本模块。

- **从旧版更新**：直接覆盖安装，设置都保留。模块 ID 没有变（`dolby_pjz110_fix`），KernelSU 里也会照常提示更新。它和 dolby-pjz110-fix 共用这个 ID，两个只能装一个。
- **玩游戏的**：重启后在杜比 App 的“高级 → 游戏全景声”里确认游戏在名单里。
- **没生效时**：在 KernelSU 里打开模块页面看原因，反馈时附上“日志”页复制的全部内容。

## 装不上或出问题：清理残留

在 KernelSU 里刷 `dolby_cleanup-1.0.zip`，重启，等一两分钟再重装模块。它会清掉本模块的文件、杜比 App（含 App 里的设置）、早期启动文件、存档和杜比数据库，并恢复由本模块关掉的音效中心和空间音频。

- 显示“安装失败”是正常的，它只负责清理，不会装成模块。
- 清理前的情况和旧日志会存到“下载”目录，报错时可以发来。
- 别的模块带着杜比文件时只点名，不会动它，要自己卸载。

## 构建

模块（需要 Python 3、Android NDK/clang）：

```sh
python3 build.py              # 产物在 dist/
bash tests/simulate.sh        # 安装和开机流程的模拟测试
python3 cleaner/build.py      # 打包清理包
bash tests/cleanup.sh         # 清理包的模拟测试
python3 tests/test_swdap.py   # 杜比音效核心的内存检查（需要 pip install unicorn）
python3 tests/test_leveler.py # 响度平衡五档的实测（另需 numpy、scipy）
python3 tests/test_wide.py    # 声场扩展、虚拟低音、横屏环绕、空间风格的实测
python3 tests/test_spatial.py # 耳机空间音频开着时，各项调音还起不起作用
python3 tests/test_reroute.py # 打开空间音频时，正在放的歌会不会切过去
python3 tests/test_dsinit.py  # 杜比音效服务收不收设置（另需 NDK）
python3 tests/test_dsee.py    # 索尼 DSEE 转接层（自己提取的库才测得全，见 dsee/README.md）
python3 tests/contrast.py     # App 里白字压在彩色上的对比度
```

App（需要 JDK 21、Android SDK 37、Gradle 9）：

```sh
cd glass-app/proj && gradle assembleRelease
cd .. && python3 tools/sync_fix.py .. base/smali   # 改过 app/src 里的类才需要
python3 tools/package.py proj/app/build/outputs/apk/release/app-release.apk \
    <sfcompose 精简图标目录> base/smali out/LunarisDolby.apk sign/lunaris_glass.p12
```

`package.py` 会把原 App 的类（`base/smali`）和新界面合成一个 APK；签名文件不在仓库里，第一次打包会自动生成新的（和发布版签名不同，覆盖安装前需先卸载）。生成的 APK 放到 `app/out/` 后再构建模块。

发版：在 GitHub 发 `v<版本>` 的 Release、传上 `dist/` 里的包，再运行 `python3 tools/update_json.py` 并提交，KernelSU 才会提示更新。

## 来源和许可

- **原模块**：科比的“一加13官方c17103杜比全景+解码器”（`一加13官方c17103杜比全景+解码器_KSU_1.zip` 是它的底包）。
- **[dolby-pjz110-fix](https://github.com/Andrea-lyz/dolby-pjz110-fix)**，Andrea-lyz，[MIT](LICENSE)：本项目从它移植而来，解码器补丁、AC4 7.1.4 渲染、头部追踪、游戏全景声等都来自它，代码同步到 1.7.0。
- **[ColorOS 音乐增强](https://github.com/Andrea-lyz/ColorOS-Audio-Policy-Patcher-Enhancer)**，Andrea-lyz，Apache-2.0（`module/enhance/`）。
- **界面**：玻璃效果用 [Glasmio](https://github.com/NEORUAA/Glasmio)，底栏的拖动动画移植自 [Kyant0/AndroidLiquidGlass](https://github.com/Kyant0/AndroidLiquidGlass)，都是 Apache-2.0；底栏观感参考 [AM++](https://github.com/Zennmn/AM-plus-plus)，没有使用它的代码。
- **头部模型**：SADIE II（University of York，Apache-2.0）、FABIAN（TU Berlin，CC BY-NC-SA 4.0，仅限非商业使用），见 [`module/hrir/NOTICE.txt`](module/hrir/NOTICE.txt)。

本项目自己写的代码同样以 [MIT](LICENSE) 发布。`stock/` 里是从 ColorOS 提取、用于校验和打补丁的系统库，和原模块底包一样，版权归杜比、OPPO / 一加及原作者所有，仅供研究与个人使用。刷机有风险，请自行备份。
