# Docker 部署指南 - 粥粥图床

## 🚀 快速开始

### 方法 1: 使用 Docker Compose（推荐）

这是最简单的方式，一键启动！

```bash
# 构建并启动容器
docker-compose up -d

# 查看运行状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 停止容器
docker-compose down

# 停止并删除镜像
docker-compose down --rmi all
```

### 方法 2: 使用 Docker 命令

```bash
# 1. 构建镜像
docker build -t zimg:latest .

# 2. 运行容器（使用 -e 参数设置备案号）
docker run -d \
  --name zimg \
  -p 80:80 \
  -e ICP_NUMBER=你的备案号 \
  --restart unless-stopped \
  zimg:latest

# 3. 查看运行状态
docker ps | grep zimg

# 4. 查看日志
docker logs -f zimg

# 5. 停止容器
docker stop zimg

# 6. 删除容器
docker rm zimg
```

---

## 📋 详细说明

### Dockerfile 说明

```dockerfile
FROM nginx:alpine                    # 使用轻量级 Alpine 版本
COPY nginx.docker.conf ...           # 自定义 Nginx 配置
COPY index.html ...                  # 复制主页面
COPY data/ ...                       # 复制图片目录
EXPOSE 80                            # 暴露 80 端口
CMD ["nginx", "-g", "daemon off;"]  # 前台运行 Nginx
```

### 关键特性

- ✅ **轻量级**: 基于 nginx:alpine，镜像体积小
- ✅ **零配置**: 开箱即用，无需修改配置
- ✅ **自包含**: 所有文件打包在镜像中
- ✅ **健康检查**: 内置 /health 端点
- ✅ **自动重启**: 容器崩溃自动重启

---

## 🔧 常用命令

### 容器管理

```bash
# 查看运行中的容器
docker ps

# 查看所有容器（包括停止的）
docker ps -a

# 查看容器详细信息
docker inspect zimg

# 实时查看日志
docker logs -f zimg

# 查看最近 100 行日志
docker logs --tail 100 zimg

# 进入容器内部
docker exec -it zimg sh

# 重启容器
docker restart zimg
```

### 镜像管理

```bash
# 查看本地镜像
docker images | grep zhouzhou

# 删除镜像
docker rmi zimg:latest

# 重新构建镜像（不使用缓存）
docker build --no-cache -t zimg:latest .

# 导出镜像
docker save zimg:latest | gzip > zimg.tar.gz

# 导入镜像
docker load < zimg.tar.gz
```

---

## 🌐 访问网站

容器启动后，可以通过以下方式访问：

- **本地访问**: http://localhost
- **局域网访问**: http://你的服务器IP
- **域名访问**: http://你的域名（需要配置 DNS）

---

## 📝 更新图片

### 方法 1: 重新构建镜像（推荐）

```bash
# 1. 添加新图片到 data 目录
# 2. 修改 index.html 中的图片路径
# 3. 重新构建并运行
docker-compose down
docker-compose up -d --build
```

### 方法 2: 使用数据卷（动态挂载）

修改 `docker-compose.yml`:

```yaml
volumes:
  - ./data:/usr/share/nginx/html/data:ro
```

然后只需更新本地 data 目录，重启容器即可：

```bash
docker-compose restart
```

---

## 🎯 自定义配置

### 修改端口

如果 80 端口被占用，可以修改为其他端口：

```yaml
# docker-compose.yml
ports:
  - "8080:80"  # 使用 8080 端口
```

或使用 Docker 命令：

```bash
docker run -d -p 8080:80 zimg:latest
```

### 修改备案号

1. 编辑 `index.html`
2. 找到底部备案号部分
3. 修改为你的实际备案号
4. 重新构建镜像

```bash
docker-compose up -d --build
```

---

## 🐛 故障排查

### 问题 1: 端口被占用

**错误信息**: `Bind for 0.0.0.0:80 failed: port is already allocated`

**解决方案**:

```bash
# 查看占用 80 端口的进程
sudo lsof -i :80

# 或修改为其他端口
docker run -d -p 8080:80 zimg:latest
```

### 问题 2: 容器无法启动

**查看日志**:

```bash
docker logs zimg
```

**常见原因**:
- 配置文件语法错误
- 端口冲突
- 权限问题

### 问题 3: 图片无法加载

**检查步骤**:

```bash
# 1. 确认图片已复制到容器
docker exec zimg ls -la /usr/share/nginx/html/data/

# 2. 检查文件权限
docker exec zimg ls -l /usr/share/nginx/html/index.html

# 3. 查看 Nginx 错误日志
docker exec zimg cat /var/log/nginx/error.log
```

### 问题 4: 容器启动但无法访问

**检查清单**:

```bash
# 1. 确认容器正在运行
docker ps | grep zimg

# 2. 测试健康检查
curl http://localhost/health

# 3. 检查防火墙
sudo ufw status
sudo firewall-cmd --list-all

# 4. 查看容器端口映射
docker port zimg
```

---

## 🔒 安全建议

### 1. 使用非 root 用户运行

在 Dockerfile 中添加：

```dockerfile
RUN addgroup -g 1000 -S nginx && \
    adduser -S -D -H -u 1000 -s /sbin/nologin -G nginx -g nginx nginx

RUN chown -R nginx:nginx /usr/share/nginx/html
USER nginx
```

### 2. 限制容器资源

```yaml
# docker-compose.yml
services:
  zimg:
    deploy:
      resources:
        limits:
          cpus: '0.5'
          memory: 512M
        reservations:
          cpus: '0.25'
          memory: 256M
```

### 3. 只读文件系统

```yaml
services:
  zimg:
    read_only: true
    tmpfs:
      - /var/cache/nginx:uid=101,gid=101
      - /var/run:uid=101,gid=101
      - /tmp:uid=101,gid=101
```

---

## 📊 性能优化

### 1. 使用多阶段构建

```dockerfile
FROM node:alpine AS builder
# ... 构建步骤

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
```

### 2. 启用 Nginx 缓存

```nginx
# nginx.docker.conf
proxy_cache_path /var/cache/nginx levels=1:2 keys_zone=my_cache:10m max_size=1g;
```

### 3. 压缩资源

```dockerfile
RUN gzip -k -9 /usr/share/nginx/html/index.html
```

---

## 🌍 生产环境部署

### 使用 Docker Swarm

```bash
# 初始化 Swarm
docker swarm init

# 部署栈
docker stack deploy -c docker-compose.yml zhouzhou

# 查看服务
docker service ls

# 扩展服务
docker service scale zhouzhou_zimg=3
```

### 使用 Kubernetes

```yaml
# k8s-deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: zimg
spec:
  replicas: 3
  selector:
    matchLabels:
      app: zhouzhou
  template:
    metadata:
      labels:
        app: zhouzhou
    spec:
      containers:
      - name: nginx
        image: zimg:latest
        ports:
        - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: zhouzhou-service
spec:
  selector:
    app: zhouzhou
  ports:
  - port: 80
    targetPort: 80
  type: LoadBalancer
```

```bash
kubectl apply -f k8s-deployment.yaml
```

---

## 📦 导出和分享

### 导出镜像

```bash
# 保存为 tar 文件
docker save zimg:latest | gzip > zimg.tar.gz

# 在其他机器上导入
docker load < zimg.tar.gz
```

### 推送到 Docker Hub

```bash
# 登录 Docker Hub
docker login

# 打标签
docker tag zimg:latest username/zimg:latest

# 推送
docker push username/zimg:latest
```

---

## ✅ 部署检查清单

- [ ] Docker 已安装
- [ ] data 目录有图片文件
- [ ] index.html 已配置正确的图片路径
- [ ] 备案号已修改
- [ ] 80 端口未被占用
- [ ] 防火墙已配置
- [ ] 容器成功启动
- [ ] 可以访问 http://localhost
- [ ] 图片正常加载
- [ ] 健康检查正常

---

## 🎉 快速参考

### 一键部署（Docker Compose）

```bash
docker-compose up -d && docker-compose logs -f
```

### 一键部署（Docker）

```bash
docker build -t zimg . && \
docker run -d --name zimg -p 80:80 zimg && \
docker logs -f zimg
```

### 停止并清理

```bash
# Docker Compose
docker-compose down --rmi all -v

# Docker
docker stop zimg && \
docker rm zimg && \
docker rmi zimg:latest
```

---

**主人～使用 Docker 部署超级简单，一条命令就能启动啦!** (*^▽^*)

如有问题，检查容器日志:
```bash
docker logs zimg
```
