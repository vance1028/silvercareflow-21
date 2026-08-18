# BENZHI_README

## 项目说明

- 项目：vance1028/silvercareflow-21
- 项目用途：面向养老机构入住照护的前后端一体化系统。前端保留原项目的登录页、侧栏布局、首页概览、老人管理、护工管理、服务管理、订单管理、健康管理和操作日志页面；数据接口和后端实现已替换为 Go 与 PostgreSQL。底层同时保留照护周期、人员分配、任务交接、照护轮次、观察复核、异常干预和全链路审计等复杂业务能力。
- Go 工具链：`golang:1.26`
- 前端工具链：Node.js 20

## 标准构建、运行和测试命令

进入容器后执行：

```bash
# 编译
cd '/app/backend' && GOTOOLCHAIN=local go build ./...
cd '/app/frontend-admin' && npm install
cd '/app/frontend-admin' && npm run build

# 启动
cd '/app/backend' && GOTOOLCHAIN=local go run ./cmd/server
cd '/app/frontend-admin' && npm run dev

# 测试
cd '/app/backend' && GOTOOLCHAIN=local go test ./...
cd '/app/frontend-admin' && npm test
```

## Docker 构建和进入容器

```bash
chmod +x build_benzhi_docker.sh
./build_benzhi_docker.sh benzhi-task-81-amd64 linux/amd64
./build_benzhi_docker.sh benzhi-task-81-arm64 linux/arm64
docker run -it benzhi-task-81-amd64:latest
docker run -it --platform linux/arm64 benzhi-task-81-arm64:latest
```

## 题目验证命令

1. 预期退出码 1：`cd 'backend' && go test ./internal/audit -run "^TestChainCommitsToEventIdentity$" -count=1 -v`

## Bug 复现

Bug 现象、触发步骤和完整错误信息见 `BUG_REPRO.md`。
