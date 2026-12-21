## 1.5.6-pma120.1（同步上游 1.5.6）
- 音频信息：播放器另起同 uid 子进程出声时（如椒盐音乐的 Direct PCM），通知也能显示音频信息（后台小程序新增 owner 命令，App 原版部分更新到上游 1.5.6）。
- 88.2 kHz 直通（DIRECT_88K，默认开）：随上游加入。改的系统音频策略库目前只适配了一加 13 的版本，Find X9 Ultra 上会自动跳过（安装时提示），等拿到本机的库再适配；临时 root 下仅 NoMount 后端会尝试。
- 在线更新：module.prop 加入 updateJson，指向本仓库的 update.json（不会收到上游一加 13 版本的更新）。
- 液态玻璃 App versionCode 50（原版类换成上游 1.5.6）。
