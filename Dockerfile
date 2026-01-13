# 粥粥图床 - Dockerfile
# 使用官方 Nginx 镜像作为基础镜像
FROM nginx:alpine

# 设置维护者信息
LABEL maintainer="粥粥图床"
LABEL description="简单的图片瀑布流展示网站 - 备案专用"

# 安装必要的工具（可选）
RUN apk add --no-cache curl

# 删除 Nginx 默认配置和网站
RUN rm -rf /usr/share/nginx/html/*
RUN rm -f /etc/nginx/conf.d/default.conf

# 复制自定义 Nginx 配置
COPY nginx.docker.conf /etc/nginx/conf.d/default.conf

# 复制网站文件到 Nginx 默认目录
COPY index.html /usr/share/nginx/html/index.html
COPY data/ /usr/share/nginx/html/data/

# 复制启动脚本
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

# 设置正确的文件权限
RUN chmod -R 755 /usr/share/nginx/html && \
    chmod +x /usr/local/bin/entrypoint.sh

# 暴露 80 端口
EXPOSE 80

# 使用 entrypoint 脚本
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
