# 粥粥图床

一个简洁优雅的图片瀑布流展示网站，专为备案需求设计。

## ✨ 特性

- 🎨 **纯CSS瀑布流布局** - 使用CSS Columns实现，性能卓越
- 📱 **完全响应式** - 自动适配桌面、平板、手机（4列→3列→2列→1列）
- ⚡ **图片懒加载** - 自动懒加载，提升页面加载性能
- 🎯 **简单易用** - 单个HTML文件，无需构建工具
- 🌈 **优雅交互** - 图片悬停缩放效果，平滑动画
- 🔧 **易于部署** - 支持Nginx/Apache/Docker等多种方式
- 🐳 **Docker支持** - 一键部署，环境隔离，开箱即用

## 📁 项目结构

```
粥粥图床/
├── index.html          # 主页面（包含所有HTML和CSS）
├── data/               # 图片目录
│   └── README.md       # 图片存放说明
├── Dockerfile          # Docker 镜像构建文件
├── docker-compose.yml  # Docker Compose 配置
├── nginx.docker.conf   # Nginx 配置（Docker专用）
├── DOCKER.md           # Docker 使用文档
└── README.md           # 项目文档（本文件）
```

## 🚀 快速开始

### 1. 添加图片

将图片文件放入 `data/` 目录，支持格式：JPG、PNG、GIF、WEBP

### 2. 修改页面

打开 `index.html`，找到瀑布流容器部分，添加你的图片：

```html
<div class="waterfall-item">
    <img
        src="data/your-image.jpg"
        alt="图片描述"
        loading="lazy"
        onerror="this.parentElement.style.display='none'"
    >
</div>
```

### 3. 修改备案号

**方式1: 使用 Docker 环境变量（推荐）**

如果使用 Docker 部署，只需修改 `docker-compose.yml` 中的环境变量：

```yaml
environment:
  - ICP_NUMBER=你的备案号
```

例如：
```yaml
environment:
  - ICP_NUMBER=京ICP备12345678号
```

**方式2: 直接修改 HTML**

编辑 `index.html` 底部的备案号占位符：

```html
<footer>
    <p>© 2025 粥粥图床 | <span id="icp">{{ICP_NUMBER}}</span></p>
</footer>
```

将 `{{ICP_NUMBER}}` 替换为你的实际备案号。

### 4. 预览网站

直接用浏览器打开 `index.html` 文件即可预览。

## 📊 技术实现

### 核心技术

- **HTML5** - 语义化标签结构
- **CSS3** - Columns布局、Flexbox、Media Queries
- **原生JavaScript** - 最小化使用，仅用于页面加载提示

### 瀑布流实现原理

使用CSS多列布局（CSS Columns）实现瀑布流：

```css
.waterfall-container {
    column-count: 4;      /* 4列布局 */
    column-gap: 16px;     /* 列间距 */
}

.waterfall-item {
    break-inside: avoid;  /* 防止图片被截断 */
}
```

### 响应式断点

- **> 1200px**: 4列（桌面大屏）
- **768px - 1200px**: 3列（桌面标准）
- **480px - 768px**: 2列（平板）
- **< 480px**: 1列（手机）

## 🌐 部署指南

### 方式1: 静态服务器

#### Nginx

```nginx
server {
    listen 80;
    server_name your-domain.com;
    root /path/to/project;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }
}
```

#### Apache

确保启用了 `mod_rewrite`，项目自带 `.htaccess`：

```apache
RewriteEngine On
RewriteBase /
RewriteRule ^index\.html$ - [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /index.html [L]
```

### 方式2: 免费托管平台

#### GitHub Pages

1. 将项目推送到GitHub仓库
2. 进入仓库 Settings → Pages
3. 选择分支并保存
4. 访问 `https://username.github.io/repository-name`

#### Vercel

1. 安装Vercel CLI: `npm i -g vercel`
2. 在项目目录运行: `vercel`
3. 按提示完成部署

#### Netlify

1. 访问 [Netlify Drop](https://app.netlify.com/drop)
2. 拖拽项目文件夹到页面
3. 自动部署完成

### 方式3: 云服务器

直接将整个项目文件夹上传到服务器，配置Web服务器指向项目目录即可。

### 方式4: Docker 部署（推荐）

#### 使用 Docker Compose（最简单）

首先，在 `docker-compose.yml` 中配置备案号：

```yaml
environment:
  - ICP_NUMBER=你的备案号
```

然后启动容器：

```bash
# 一键启动
docker-compose up -d

# 查看运行状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 停止容器
docker-compose down
```

访问地址: `http://localhost:8888`

#### 使用 Docker 命令

使用 `-e` 参数设置备案号环境变量：

```bash
# 构建镜像
docker build -t zimg .

# 运行容器（指定备案号）
docker run -d \
  --name zimg \
  -p 80:80 \
  -e ICP_NUMBER=你的备案号 \
  --restart unless-stopped \
  zimg
```

访问地址: `http://localhost`

#### Docker 优势

- ✅ 环境隔离，不污染系统
- ✅ 一键部署，开箱即用
- ✅ 跨平台，Windows/Linux/Mac 通用
- ✅ 自动重启，高可用性
- ✅ 易于迁移和扩展

#### 修改配置

如需修改端口映射，编辑 `docker-compose.yml`:

```yaml
ports:
  - "8080:80"  # 使用 8080 端口
```

然后重新构建:
```bash
docker-compose up -d --build
```

#### 详细文档

查看 `DOCKER.md` 获取完整的 Docker 使用指南，包括：
- 详细的部署步骤
- 故障排查指南
- 性能优化建议
- 生产环境部署方案

## 🎨 自定义样式

### 修改主题色

在 `index.html` 的 `<style>` 标签中找到：

```css
header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}
```

修改为你喜欢的颜色：

```css
header {
    background: linear-gradient(135deg, #your-color1 0%, #your-color2 100%);
}
```

### 修改列数

修改 `.waterfall-container` 的 `column-count` 值：

```css
.waterfall-container {
    column-count: 5; /* 改为5列 */
}
```

### 修改间距

修改 `column-gap` 和 `margin-bottom`：

```css
.waterfall-container {
    column-gap: 20px; /* 列间距 */
}

.waterfall-item {
    margin-bottom: 20px; /* 图片间距 */
}
```

## 📱 浏览器兼容性

| 浏览器 | 支持情况 |
|--------|---------|
| Chrome 88+ | ✅ 完全支持 |
| Firefox 88+ | ✅ 完全支持 |
| Safari 14+ | ✅ 完全支持 |
| Edge 88+ | ✅ 完全支持 |
| IE11 | ⚠️ 需要添加 `-webkit-` 前缀 |

## 🔧 常见问题

### Q: 图片加载不出来？

A: 检查以下几点：
1. 图片是否正确放入 `data/` 目录
2. HTML中的 `src` 路径是否正确
3. 图片文件名是否区分大小写
4. 图片格式是否受支持

### Q: 如何调整瀑布流列数？

A: 修改CSS中的 `column-count` 值，参考上面的"自定义样式"部分。

### Q: 可以添加其他功能吗？

A: 可以，但建议保持简洁。如需添加功能，请确保不影响备案审核。

### Q: 备案需要多久？

A: 一般需要7-20个工作日，具体取决于当地管局。

## 📝 优化建议

### 图片优化

1. **压缩图片** - 使用TinyPNG或ImageOptim压缩
2. **使用WebP格式** - 更小的文件大小
3. **控制尺寸** - 建议宽度不超过1920px
4. **使用渐进式JPEG** - 提升加载体验

### 性能优化

1. 启用CDN加速
2. 开启Gzip压缩
3. 设置浏览器缓存
4. 使用图片懒加载（已内置）

## 📄 许可证

MIT License - 自由使用、修改和分发

## 🙏 致谢

感谢使用粥粥图床！如有问题或建议，欢迎反馈。

---

**祝你备案顺利！** 🎉
