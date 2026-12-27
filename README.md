# OPPO Find X9 Ultra 杜比全景声移植模块

把 [Andrea-lyz/dolby-pjz110-fix](https://github.com/Andrea-lyz/dolby-pjz110-fix)（一加 13 / PJZ110 的杜比全景声 + 解码器模块）移植到 **OPPO Find X9 Ultra（PMA120）· ColorOS 17 · KernelSU + NoMount**，并附带一套液态玻璃风格的杜比 App 界面。

当前版本：`1.7.0-pma120.7`（同步上游 `1.7.0`，并入 ColorOS 音乐增强 `4.3.0`）。上游原有功能和技术说明见 [README.upstream.md](README.upstream.md)，更新记录见 [CHANGELOG.md](CHANGELOG.md)。

> 原模块作者：科比；PJZ110 修复与增强：Andrea-lyz；Find X9 Ultra 移植与液态玻璃界面：本仓库。

## 移植改动

- **适配 Find X9 Ultra 系统库**：`libmediaplayerservice`（NuPlayer 补丁）和 `libaudioflinger`（游戏全景声）按 PMA120 的实际偏移重做，同时支持 17.0.2.300 前后两个系统版本；安装时逐个校验库的 sha256，不认识的版本不动手。
- **头部模型（HRIR）**：Find X9 Ultra 的空间音频房间模型与 PJZ110 一致，默认开启。
- **安装检查**：系统音效配置被其他模块（如 JamesDSP）改过时，安装中止并直接说出是哪个模块；兼容旧版本移植留下的配置。
- **省电**：扬声器空间音频守护改为事件驱动（音频路由 / 空间音频回调），不再轮询；日志分 3 档。
- **临时 root 自动应用**：用临时 root（开机后才加载 KernelSU）时，模块装好即可使用，开机完成后自动补应用杜比服务，无需手动执行；这种模式下游戏杜比全景声不生效。
- **在线更新**：KernelSU 管理器里可直接检查更新（`update.json` 指向本仓库 Release，不会收到上游一加 13 版本）。
- **并入 ColorOS 音乐增强**：上游 1.6.0 把 88.2 kHz 直通移到了独立模块 [ColorOS-Audio-Policy-Patcher-Enhancer](https://github.com/Andrea-lyz/ColorOS-Audio-Policy-Patcher-Enhancer)（Apache-2.0），本仓库把它的 4.3.0 并入 `module/enhance/`：88.2 kHz 起直通（可按播放器指定、带音量补偿）、系统音乐音效名单、高精度重采样。和杜比部分互不依赖，`config.conf` 的 `MUSIC_ENHANCE=0` 可关；安装时自动搬来独立模块的设置并让它卸载。Find X9 Ultra 17.0.2.300 的两个音频策略库与一加 13 逐字节相同，原模块的直通测试用本机原厂库全部通过。需要 NoMount 元模块。
- **游戏全景声名单**：NoMount 2.4.0 起，模块文件只给系统进程看，游戏要在名单里才放行。杜比 App 的“高级”页和 KernelSU 的模块页面都能改，重开游戏生效；第一次安装时自动加入带杜比插件的游戏。旧版 NoMount（2.3.1 起）和其他元模块仍可安装，按老办法对所有应用生效。
- **解码清单按本机生成**：杜比解码器并进系统自带的 `media_codecs_vendor_audio.xml`，安装时以手机自己的那份为底。
- **杜比音效核心的内存错误**：放 7.1.4 时音频服务会随机崩溃，根子在原厂 `libswdap.so`（换声道数后缓冲太小、虚拟低音多处理一个声道等）。按指令逐处修补，说明在 `patch/patch_libs.py` 的“补丁 3”；`tests/test_swdap.py` 用模拟器在电脑上直接跑这个库，照手机的操作顺序验证。
- **响度平衡五档重做**：原来后四档放正常音乐时输出完全一样，而且一打开就固定加 2～4 dB。现在每档都有区别，扬声器和耳机分开调校，不再突然变响。参数和说明在 `LevelerTuning.java`；`tests/test_leveler.py` 在电脑上运行真实的杜比核心和杜比服务，逐档量响度。
- **虚拟低音和声场扩展**：外放可单独开关虚拟低音并选强度；外放和耳机都能调声场宽度。杜比自带的虚拟低音只管 76～166 Hz、最多 4 次谐波，手机外放几乎听不出来，所以在核心里另加了一段低音谐波（`patch/swdap_field.c`，放在杜比处理之前，仍经过它给喇叭做的限幅）：低音分成 5 段，每段只生成 3 个谐波，不削波；谐波的量跟着歌走，不会盖过歌。杜比服务没有对应的参数，借一个没有实际作用的参数带给核心（杜比服务会改写这个参数，`patch_libs.py` 的 `patch_service` 去掉了那处分支）；不用时和原来逐位相同。`tests/test_wide.py` 在电脑上逐档验证，包括有没有失真。模块页面（WebUI）的状态页能看到核心正在用的档位和加上的谐波有多响。
- **横屏环绕（试验）**：外放的串扰消除，横拿手机正对着听时更宽，人声不变。滤波器由 `patch/xtc_design.py` 按几何模型算出，在 `patch/swdap_field.c` 里实时处理，和杜比自己的虚拟环绕二选一。
- **耳机空间风格**：清澈 / 标准 / 房间，改的是杜比核心自带的耳机虚拟环绕的房间参数（`patch/swdap_field.c`）。标准就是原厂，逐位相同。
- **App 数据目录标签修复**：系统更新后数据目录 SELinux 标签错乱导致的闪退，开机自动修复。

## 液态玻璃界面（glass-app/）

在原版杜比 App（Material 界面）之外，增加一套 iOS 26 风格的液态玻璃界面，两套界面可随时切换（“外观”页里切到原版，原版界面右下角的圆钮切回来）：

- 液态玻璃底栏：清透材质（边缘折射后面的内容）、按住变透镜的选中块（整条都能拖，带色散）、按背景明暗自动反色，往下翻收成小圆钮、往上翻展开；材质、扩散强度、离底高度在“外观”页调。玻璃用 [Glasmio](https://github.com/NEORUAA/Glasmio)，拖动动画移植自 [Kyant0/AndroidLiquidGlass](https://github.com/Kyant0/AndroidLiquidGlass)（都是 Apache-2.0，已标注出处），观感参考 [AM++](https://github.com/Zennmn/AM-plus-plus)（未使用其代码）；
- 液态玻璃分段控件、开关、按钮（基于 [Glasmio](https://github.com/neoruaa/glasmio)）；
- 两种风格：液态玻璃（蓝）/ Apple Music（红色主色、流动彩色背景、粗体分组标题）；深色模式可选跟随系统 / 浅色 / 深色；
- iOS 原生动画：切标签保留各页滚动位置、再点一次回到顶部、表格行展开收起、均衡器曲线变形、子页面推入返回；触感反馈；
- “音乐”页：ColorOS 音乐增强的全部设置（播放器直通、音量补偿、Tidal 24 位、重采样、音效名单和模板、实验室功能），取代它原来的 KernelSU 网页；
- AutoEQ 配置单独成卡，点开浏览 8000 多个耳机配置；可调的玻璃透明度和按钮柔光。

## 构建

模块（需要 Python 3、Android NDK/clang，详见上游说明）：

```sh
python3 build.py            # 产物在 dist/
bash tests/simulate.sh      # 安装流程模拟测试
python3 tests/test_swdap.py # 杜比音效核心的内存检查（需要 pip install unicorn）
python3 tests/test_leveler.py # 响度平衡五档的实测（另需 numpy、scipy）
python3 tests/test_wide.py    # 声场扩展、虚拟低音的实测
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
