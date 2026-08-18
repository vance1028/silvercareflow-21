# 以 Go 镜像为基础，再装 Node.js，两套工具链都保留
FROM golang:1.26

# 安装 Node.js 20（前端构建需要）
RUN apt-get update && apt-get install -y curl \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Go 依赖
COPY backend/go.mod backend/go.sum ./backend/
RUN cd backend && go mod download

# 前端依赖（按检测到的实际目录：frontend-admin/）
COPY frontend-admin/package.json frontend-admin/package-lock.json ./frontend-admin/
RUN cd frontend-admin && npm install

# 复制所有项目文件
COPY . .

# 预编译后端 + 构建前端，确认两边都能通过
RUN cd backend && go build ./... && cd /app/frontend-admin && npm run build

CMD ["bash"]
