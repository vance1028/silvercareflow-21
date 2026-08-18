# Bug Reproduction

## 包的性质

当前 test_model_fix 保存的是被测模型修复后的结果源码，不是初始含 Bug 源码。要复现原始缺陷，必须检出下面固定的 parent SHA；不要在当前修复结果源码上期待重新出现修复前失败。生成系统使用的可信验证补丁和完整验证日志仅在本地留存，不提交到结果分支。

## 问题现象

两条详情相同但请求关联编号不同的审计事件，从空链开始计算后得到完全相同的链头，导致审计链无法证明事件身份。请先不要修改代码，定位哈希输入丢失了哪些信息并给出实际证据。

## 含 Bug 版本

- 仓库：vance1028/silvercareflow-21
- 仓库地址：https://github.com/vance1028/silvercareflow-21.git
- parent SHA：1851a6a25e78a685019409ca28002b95fb4702b2

## 复现步骤

```bash
git clone -- https://github.com/vance1028/silvercareflow-21.git bug-repro
cd bug-repro
git checkout --detach 1851a6a25e78a685019409ca28002b95fb4702b2
cd 'backend' && go test ./internal/audit -run "^TestChainCommitsToEventIdentity$" -count=1 -v
```

## 双架构完整错误信息

### linux/amd64

- 容器内复现预期退出码：1
- 容器内复现实际退出码：1

stdout：

```text
$ go test ./internal/audit -run "^TestChainCommitsToEventIdentity$" -count=1 -v
=== RUN   TestChainCommitsToEventIdentity
    chain_contract_test.go:20: events with different correlation ids produced the same chain head
--- FAIL: TestChainCommitsToEventIdentity (0.00s)
FAIL
FAIL	eldercare-coordination/internal/audit	0.002s
FAIL

```

stderr：

```text
(empty)
```

### linux/arm64

- 容器内复现预期退出码：1
- 容器内复现实际退出码：1

stdout：

```text
$ go test ./internal/audit -run "^TestChainCommitsToEventIdentity$" -count=1 -v
=== RUN   TestChainCommitsToEventIdentity
    chain_contract_test.go:20: events with different correlation ids produced the same chain head
--- FAIL: TestChainCommitsToEventIdentity (0.01s)
FAIL
FAIL	eldercare-coordination/internal/audit	0.109s
FAIL

```

stderr：

```text
(empty)
```

## 通过条件

准确指出链哈希实际提交的数据范围以及请求身份未参与哈希的因果机制，并用两条仅身份不同的事件证明碰撞。
结论必须包含具体 Go 文件、具体符号、错误行为及其导致题面症状的完整因果机制，并提供实际代码阅读或定向复现证据。
先不要修改代码；目标仓库必须保持零改动，不得用猜测、泛化描述或修复方案代替根因证据。
