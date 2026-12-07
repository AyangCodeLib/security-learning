# 第 1 个月：Web 打底 + CTF 入门

每周约 15 小时。主线是 PortSwigger 实验，CTF 题用来巩固同一周的漏洞类型。

## 第 1 周：搭环境 + SQL 注入

**环境（约 2h）**
- [ ] 装好 Burp Suite Community，配置浏览器代理和 CA 证书（推荐 FoxyProxy）
- [ ] 注册 PortSwigger、BUUCTF、CTFHub 账号
- [ ] 本地装 Docker，拉取 sqli-labs 镜像
- [x] 建笔记仓库

**学习（约 8h）**
- [ ] PortSwigger **SQL injection**：Apprentice 全部 + Practitioner 中 UNION 注入、盲注（布尔和时间）
- [ ] 弄清：不同数据库（MySQL / PostgreSQL / Oracle）语法差异、报错注入原理、带外（OOB）注入原理

**CTF（约 4h）**
- [ ] sqli-labs 第 1–20 关（手工注入，不用 sqlmap）
- [ ] BUUCTF Web 区 SQL 注入题 5 道

**产出（约 1h）**
- [ ] SQL 注入速查表 → `cheatsheets/sqli.md`

## 第 2 周：客户端漏洞（XSS / CSRF / CORS）

**学习（约 9h）**
- [ ] PortSwigger **XSS**：反射型、存储型、DOM 型 + 上下文逃逸
- [ ] PortSwigger **CSRF**：Token 绕过、SameSite 绕过、Referer 校验绕过
- [ ] PortSwigger **CORS** 和 **Clickjacking**
- [ ] 理解同源策略与 CSP

**CTF（约 5h）**
- [ ] CTFHub 技能树 → Web → XSS
- [ ] alert(1) to win / prompt(1) to win
- [ ] BUUCTF XSS / 前端题 3 道

**产出（约 1h）**
- [ ] XSS payload 速查表（HTML / 属性 / JS / URL 四种上下文）→ `cheatsheets/xss.md`

## 第 3 周：服务端漏洞（SSRF / 文件类 / 命令注入 / XXE）

**学习（约 9h）**
- [ ] PortSwigger **Path traversal**、**File upload**、**OS command injection**
- [ ] PortSwigger **SSRF**：基础 + 黑名单绕过
- [ ] PortSwigger **XXE**
- [ ] 补充：PHP 文件包含（LFI/RFI）、php:// 伪协议

**CTF（约 5h）**
- [ ] CTFHub 技能树：文件上传、RCE、SSRF
- [ ] BUUCTF 文件包含 / 命令执行 / 上传题 5 道

**产出（约 1h）**
- [ ] 命令执行绕过笔记（空格、关键字、长度限制、无回显外带）→ `cheatsheets/rce-bypass.md`

## 第 4 周：访问控制 + 逻辑漏洞 + PHP 反序列化 + 第一场比赛

**学习（约 7h）**
- [ ] PortSwigger **Access control**（越权、IDOR）和 **Authentication**（重点）
- [ ] PortSwigger **Business logic vulnerabilities**
- [ ] PHP 反序列化：魔术方法、POP 链、`__wakeup` 绕过

**CTF（约 7h）**
- [ ] BUUCTF PHP 反序列化题 3 道
- [ ] 打一场线上赛（CTFtime / 高校新生赛、公开赛）
- [ ] 赛后挑 2 道没做出的题，看 WP 后复现

**产出（约 1h）**
- [ ] 第一篇公开 WP → `writeups/ctf/`
- [ ] 月度复盘 → `plan/month-01-review.md`

## 执行原则

- 卡住 30 分钟就看提示 / WP，看完关掉自己从头做一遍
- Expert 级实验先跳过，第 2–3 个月再回来
- 进度落后时，优先保证 PortSwigger 主线和第 4 周的比赛
