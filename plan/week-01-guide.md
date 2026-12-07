# 第 1 周学习指南：搭环境 + SQL 注入

> 配合 [第 1 个月计划](month-01.md) 使用。名词不懂查 [术语表](../notes/glossary.md)。建议先完成 [第 0 周](week-00-basics.md)。

**本周唯一目标：拿到一个陌生的注入点，能在 10 分钟内手工判断出类型并拖出数据，并且能用 Python 写一个盲注脚本。**

## 按天安排（约 15h）

| 天 | 任务 | 时长 |
|---|---|---|
| 1 | 搭环境 + 注册账号 + PortSwigger 前 2 个实验 | 2.5h |
| 2 | PortSwigger UNION 注入系列 | 2h |
| 3 | sqli-labs 1–10 关 | 2.5h |
| 4 | PortSwigger 盲注系列 + 写盲注脚本 | 3h |
| 5 | sqli-labs 11–20 关 | 2h |
| 6 | BUUCTF 5 道题 | 2h |
| 7 | 整理速查表 + 补没懂的地方 | 1h |

PortSwigger 和 sqli-labs 交叉着做：前者学原理，后者把同一个手法练熟。

## 1. 环境（第 1 天）

- **Burp Suite Community**（抓包改包工具）：官网下载 macOS 版，代理监听 `127.0.0.1:8080`。
  - 浏览器建议单独用 Firefox + FoxyProxy 插件（一键切换是否走 Burp），不影响平时上网。
  - 代理开着时访问 `http://burp` 下载 CA 证书，导入 Firefox，否则 HTTPS 网站会报错。
  - 本周最常用的功能：**Proxy → HTTP history**（看请求）、**Repeater**（改请求后重发）。**Intruder**（批量发包）社区版有限速，盲注改用自己写的脚本。
- **Docker**（一键运行别人打包好的环境）：Mac 推荐 OrbStack。
- **sqli-labs**（SQL 注入练习靶场）：
  ```bash
  docker run -d --name sqli -p 8081:80 --platform linux/amd64 acgpiano/sqli-labs
  ```
  M 系列芯片需要 `--platform`（模拟运行，会慢一点）。打开 `http://localhost:8081`，先点 **Setup/reset Database**。
- **账号**：PortSwigger、BUUCTF（buuoj.cn）、CTFHub。

## 2. PortSwigger SQL injection（第 1、2、4 天）

先读模块讲解再做实验。流程：**自己做 → 卡住 20–30 分钟看提示 → 看完答案关掉，从头再做一遍。**

顺序和要搞懂的点：
1. **WHERE 子句注入、登录绕过**：`'` 怎么闭合字符串，`--` 怎么注释掉后面的语句
2. **UNION 系列**（确定列数 → 找文本列 → 拿数据 → 一列显示多个值）：整周最重要的基本功
3. **查数据库版本**（MySQL / Oracle）、**列出数据库内容**（非 Oracle / Oracle）：顺便学语法差异
4. **盲注**：条件响应 → 条件报错 → 显式报错 → 时间延迟 → 时间延迟拿数据
5. **带外（OOB）注入**需要 Burp Collaborator，社区版没有，看懂原理即可

需要记下来的语法差异：

| | MySQL | PostgreSQL | Oracle |
|---|---|---|---|
| 注释 | `-- `（后面有空格）或 `#` | `--` | `--` |
| 字符串拼接 | `concat(a,b)` | `a\|\|b` | `a\|\|b` |
| 版本 | `@@version` | `version()` | `SELECT banner FROM v$version` |
| 列出表 | `information_schema.tables` | 同左 | `all_tables` |
| 延时 | `sleep(5)` | `pg_sleep(5)` | `dbms_pipe.receive_message('a',5)` |
| 特殊之处 | — | — | `SELECT` 必须带 `FROM dual` |

## 3. sqli-labs 1–20 关（第 3、5 天）

**规则：不用 sqlmap，每关都在 Burp Repeater 里手工完成，目标是拿到 `security.users` 表的数据。**

通用流程（以后遇到任何注入点都这么走）：
1. **找闭合方式**：试 `'` `"` `')` `")`，看是否报错；用 `and 1=1` / `and 1=2` 确认
2. **判断回显**：有回显 → UNION；没回显但有报错 → 报错注入；都没有 → 盲注
3. **确定列数**：`order by N`
4. **拿数据**：`database()` → 表名 → 列名 → 数据

| 关卡 | 重点 |
|---|---|
| 1–4 | UNION 注入，区别只在闭合方式（`'`、数字型、`')`、`")`） |
| 5–6 | 报错注入：`extractvalue()`、`updatexml()`（每次最多 32 个字符，配合 `substr` 分段） |
| 7 | `into outfile` 写文件（了解即可） |
| 8 | 布尔盲注 |
| 9–10 | 时间盲注 |
| 11–16 | POST 表单注入，手法同上 |
| 17 | UPDATE 语句注入 |
| 18–20 | User-Agent / Referer / Cookie 注入 |

**第 4 天重点：用 Python 写盲注脚本** → `tools/blind_sqli.py`
- 先在第 8 关跑通：`requests` + 二分法逐字符猜 `database()`
- 再加时间盲注模式，在第 9 关跑通
- 以后做 CTF 改参数就能复用

## 4. BUUCTF 5 道（第 6 天）

| 题目 | 考点 |
|---|---|
| [极客大挑战 2019] EasySQL | 万能密码，热身 |
| [极客大挑战 2019] LoveSQL | 标准 UNION 注入 |
| [极客大挑战 2019] BabySQL | 关键字被删除 → 双写绕过 |
| [极客大挑战 2019] HardSQL | 空格和 `=` 被过滤 → 报错注入 + 括号代替空格 |
| [强网杯 2019] 随便注 | 堆叠注入、`handler`、改表名（做不出来正常，看 WP 学会） |

CTF 和靶场的区别：CTF 的核心是**猜出过滤了什么，再想办法绕过**。

## 5. 笔记和速查表（每天 + 第 7 天）

- `notes/web/sqli.md`：原理笔记——为什么能注入、payload、失败时换什么方法
- `cheatsheets/sqli.md`：只放能直接复制的：判断流程、语法表、常用 payload、绕过方法（大小写、双写、内联注释 `/*!*/`、编码、括号代替空格）
- 挑一两道 BUUCTF 题按 `writeups/TEMPLATE.md` 写 WP

## 本周完成标准

- [ ] 不看笔记，能说出"判断闭合 → 判断回显 → 选注入方式"
- [ ] 能对 MySQL、Oracle 分别手写 UNION 注入
- [ ] 盲注脚本能跑通 sqli-labs 第 8、9 关
- [ ] 5 道 BUUCTF 至少独立做出 3 道
