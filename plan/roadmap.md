# 总路线：Web 渗透 → 红队

> 方向：兴趣驱动，从 Web 渗透入门，逐步走向完整渗透测试和红队。
> 起点：有编程基础，安全零基础。名词看不懂就查 [术语表](../notes/glossary.md)。

## 这份路线是怎么来的

- **主干来自社区公认的入门路径**：先 Web 漏洞（PortSwigger），再完整渗透流程（TryHackMe / Hack The Box），再内网与域渗透，最后红队。国内外很多学习路线和岗位要求都是这个顺序。
- **按你的情况裁剪过**：有编程基础，所以不单独花几个月学编程，而是直接写脚本练习（比如盲注脚本）；安全零基础，所以加了第 0 周补 HTTP 和 Linux 的概念。
- **它不是某一门课的大纲**，而是用几个免费平台拼起来的：每个阶段挑最合适的平台当主干，中文视频作为补充。
- **局限**：平台的免费范围和课程内容会变，以官网当前页面为准。

## 用课程当主干可行吗？

可行，也推荐这么做：**课程给顺序和讲解，靶场给练习，我们的计划只负责排时间和定产出。** 原则是：

1. **每个阶段只选一门主课**，不要同时开好几门，看到一半就换。
2. **课程和计划冲突时听课程的顺序**，计划跟着调整时间。
3. **视频只当辅助**：看完一个知识点，一定马上去靶场动手做一遍。
4. 每阶段结束时做复盘，在 `plan/` 里调整下一阶段。

## 阶段与主干课程

| 阶段 | 时间 | 目标 | 主干（免费） | 练习 |
|---|---|---|---|---|
| 0. 补概念 | 第 0 周 | 知道 HTTP、Linux、网络在干什么 | TryHackMe 免费入门房间（Pre Security 路径里的免费部分） | Linux 命令行游戏 OverTheWire Bandit 前 10 关 |
| 1. Web 漏洞 | 第 1–2 个月 | 掌握 OWASP Top 10 常见漏洞 | **PortSwigger Web Security Academy**（全部免费） | sqli-labs、DVWA、BUUCTF、CTFHub |
| 2. 完整渗透流程 | 第 3–4 个月 | 信息收集 → 打点 → 拿 shell → 提权 | **TryHackMe 免费房间 + HTB Academy 免费模块** | HTB 免费靶机、Vulhub 复现 CVE |
| 3. 内网与域渗透 | 第 5–6 个月 | 横向移动、Active Directory 攻击 | TCM Security 免费课程、HTB Academy 相关模块 | 自建 AD 实验环境（虚拟机） |
| 4. 红队 | 第 7 个月起 | C2、权限维持、OPSEC，理解完整攻击链 | TryHackMe 红队相关免费内容 | HTB Pro Labs（付费，届时再考虑） |

CTF 和漏洞赏金贯穿全程：CTF 从第 1 个月开始打，漏洞赏金从第 5 个月左右开始。

## 免费学习资源

### 英文平台（主干）
- [PortSwigger Web Security Academy](https://portswigger.net/web-security)：Web 漏洞的权威教材 + 在线实验，完全免费
- [TryHackMe](https://tryhackme.com/)：引导式在线靶场，大量免费房间，适合零基础
- [HTB Academy](https://academy.hackthebox.com/)：Hack The Box 的课程平台，有一部分免费模块，注册时以官网说明为准
- [TCM Security 免费课程](https://academy.tcm-sec.com/p/learn-penetration-testing-free)：有完整的免费入门课；他们 YouTube 上的 Practical Ethical Hacking 老版本也能看
- [pwn.college](https://pwn.college/)：二进制方向，暂时用不上

### 中文视频（辅助）
- B 站搜索："Burp Suite 教程"、"sqli-labs 通关"、"SRC 漏洞挖掘"、"内网渗透"
- **挑视频的方法**：先看评论区和前几集；优先选**边讲边在靶场演示**的；标题写着"全套、最全、几百集"的，往往是拼凑的营销号，谨慎选择
- 文字资料：先知社区、FreeBuf、安全客
