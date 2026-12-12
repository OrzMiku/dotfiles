---
name: orz-commit-msg
description: 生成 commit msg
---

按我指定的范围写。没指定时，有暂存改动就只看 `git diff --cached`，否则看工作区，包括新增文件。

沿用仓库约定或近期提交的写法。没有改动就直说。否则只输出一条能直接粘贴的提交信息，不加解释，不提交。
