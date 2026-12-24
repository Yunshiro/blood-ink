---
description: Review current branch against main
agent: plan
subagent: true
---

请审查当前分支相对默认分支（通常是 main）的改动。

先阅读：
- AGENTS.md：项目约定与完成标准
- REVIEW.md：审查范围、禁止项、输出格式和风险路径

要求：
- 不要修改任何文件。
- 只报告影响行为、数据、兼容性、安全或文档正确性的真实问题。
- 每个发现给出 file:line、具体失败场景或复现方式、严重级别，以及是否为本次引入。
- 不报格式、命名、死代码等 lint 已覆盖的问题。
- 没问题就输出 "No issues"。
- 最后给出建议运行的验证命令。

用 `git diff main...HEAD` 查看改动；如果默认分支不是 main，请替换。