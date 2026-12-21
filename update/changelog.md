## 1.5.6-pma120.2
- 安装：手机上的 clearkey 系统清单（/vendor/etc/vintf/manifest/android.hardware.drm-service.clearkey.xml）和记录的版本不同时不再中止。先确认没有别的模块改过它、里面也还没有杜比服务，再在本机那份末尾加上杜比的三条服务，按新内容记账，开机时照样逐字节核对。覆盖安装时用上次留下的原清单底稿。被别的模块改过会点名是哪个模块。
- 电脑模拟测试新增 7 项。

## 1.5.6-pma120.1（同步上游 1.5.6）
- 音频信息：播放器另起同 uid 子进程出声时（如椒盐音乐的 Direct PCM），通知也能显示音频信息（后台小程序新增 owner 命令，App 原版部分更新到上游 1.5.6）。
- 88.2 kHz 直通（DIRECT_88K，默认开）：随上游加入。核对过 Find X9 Ultra 17.0.2.300 的 libaudiopolicyextimpl.so 和 libaudiopolicymanagerdefault.so，与一加 13 逐字节相同，上游补丁直接适用，改完校验值一致；原厂库存进 stock/。临时 root 下仅 NoMount 后端生效。
- 在线更新：module.prop 加入 updateJson，指向本仓库的 update.json（不会收到上游一加 13 版本的更新）。
- 液态玻璃 App versionCode 50（原版类换成上游 1.5.6）。
