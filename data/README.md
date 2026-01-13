# 图片存放目录

## 使用说明

此目录用于存放要在网站瀑布流中展示的图片。

## 如何添加图片

1. 将图片文件复制到此目录（`data/`）
2. 支持的图片格式：JPG、JPEG、PNG、GIF、WEBP
3. 建议图片宽度不小于 800px，以获得最佳展示效果

## 如何在页面中显示图片

打开 `index.html` 文件，找到 `<main class="waterfall-container">` 部分，按照以下格式添加图片：

```html
<div class="waterfall-item">
    <img
        src="data/your-image-name.jpg"
        alt="图片描述"
        loading="lazy"
        onerror="this.parentElement.style.display='none'"
    >
</div>
```

### 示例

如果你的图片文件名是 `photo1.jpg`，则添加：

```html
<div class="waterfall-item">
    <img
        src="data/photo1.jpg"
        alt="照片1"
        loading="lazy"
        onerror="this.parentElement.style.display='none'"
    >
</div>
```

## 图片命名建议

- 使用有意义的文件名（如：`sunset-2024.jpg`）
- 避免使用中文文件名
- 避免使用特殊字符和空格
- 建议使用小写字母和连字符

## 注意事项

- 图片会按页面中的顺序从上到下、从左到右排列
- 如果图片加载失败，该项会自动隐藏
- 所有图片都会自动应用懒加载，提升性能
- 图片会自动适应瀑布流布局，无需手动调整尺寸

## 批量添加图片的小技巧

如果你有很多图片要添加，可以使用以下方式批量生成HTML代码：

1. 将所有图片放入此目录
2. 使用脚本或手动为每张图片创建一个 `<div class="waterfall-item">` 块
3. 确保每张图片的 `src` 属性正确指向文件名

---

**提示**：此 `README.md` 文件只是说明文档，不会被网站显示，可以随时删除或保留。
