# Security Learning

个人网络安全学习记录：CTF、Web 安全、漏洞赏金。

> ⚠️ 本仓库所有内容仅用于学习与授权测试。只在自己的环境、授权靶场、CTF 比赛或明确授权的漏洞赏金项目范围内实践。

## 目标

- 兴趣驱动，从 Web 渗透入门，走向红队
- 参加 CTF 比赛
- 漏洞赏金（SRC / HackerOne / Bugcrowd）

## 目录结构

| 目录 | 内容 |
|---|---|
| [`plan/`](plan/) | 学习计划与月度复盘 |
| [`notes/`](notes/) | 按方向整理的知识笔记（web / pwn / crypto / misc） |
| [`cheatsheets/`](cheatsheets/) | 速查表（payload、绕过技巧等） |
| [`writeups/ctf/`](writeups/ctf/) | CTF 题目 WP |
| [`writeups/bugbounty/`](writeups/bugbounty/) | 已公开 / 已修复漏洞的复盘（脱敏） |
| [`tools/`](tools/) | 自己写的小脚本 |

## 从这里开始

- 🗺️ [总路线：Web 渗透 → 红队](plan/roadmap.md)（含免费课程和视频资源）
- 📖 [术语表（小白版）](notes/glossary.md)：每个软件、名词是干什么的

## 进度

- [ ] 第 0 周：补概念 → [指南](plan/week-00-basics.md)
- [ ] 第 1 个月：Web 打底 + CTF 入门 → [计划](plan/month-01.md) · [第 1 周指南](plan/week-01-guide.md)
- [ ] 第 2 个月
- [ ] 第 3 个月

## 常用资源

- [PortSwigger Web Security Academy](https://portswigger.net/web-security)
- [pwn.college](https://pwn.college/)
- [BUUCTF](https://buuoj.cn/) · [CTFHub](https://www.ctfhub.com/) · [CTFtime](https://ctftime.org/)
- [HackerOne Hacktivity](https://hackerone.com/hacktivity)

## 多端同步（Obsidian + Git）

整个仓库就是一个 Obsidian 仓库（vault），已经内置并启用了 [Obsidian Git](https://github.com/Vinzent03/obsidian-git) 插件：每 5 分钟自动提交和推送，打开时以及之后每 5 分钟自动拉取。

| 设备 | 怎么接入 |
|---|---|
| 电脑（Win / Mac / Linux） | `git clone git@github.com:AyangCodeLib/security-learning.git`，然后在 Obsidian 里用"打开文件夹作为仓库"打开它，提示信任插件时选择信任 |
| 手机（Android / iOS） | 新建一个空仓库 → 安装 Git 插件 → 执行命令 `Git: Clone an existing remote repo`，填 HTTPS 地址，用户名填 GitHub 用户名，密码填 [Fine-grained Token](https://github.com/settings/personal-access-tokens)（只授权本仓库的 Contents 读写）。手机端不支持 SSH |
| 无界面服务器 | `scripts/sync.sh`，由 systemd 用户定时器每 5 分钟运行一次 |

**避免冲突**：尽量不要在两台设备上同时编辑同一篇笔记；切换设备前先手动执行一次 `Git: Commit-and-sync`。真的冲突了，插件或脚本不会强推，按提示手工解决即可。
