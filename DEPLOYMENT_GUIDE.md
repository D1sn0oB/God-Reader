# God Reader - GitHub Pages 部署指南

本指南将帮助您将 God Reader 部署到 GitHub Pages 上，确保网站能够正常运行并获得最佳性能。

## 准备工作

### 1. GitHub 账户
- 确保您拥有一个 GitHub 账户
- 如果没有，请访问 [GitHub](https://github.com/) 注册一个

### 2. 仓库准备
- 在 GitHub 上创建一个新的仓库，建议命名为 `god-reader` 或类似名称
- 或者使用现有的仓库

### 3. 本地文件结构
确保您的本地项目文件结构如下：

```
god-reader/
├── reader.html          # 主应用文件
├── 404.html             # 404错误页面
├── sitemap.xml          # 站点地图
├── robots.txt           # 爬虫规则文件
├── DEPLOYMENT_GUIDE.md  # 本部署指南
└── README.md            # 项目说明文件（可选）
```

## 部署步骤

### 方法一：直接推送文件到仓库

1. **克隆仓库**
   ```bash
   git clone https://github.com/yourusername/god-reader.git
   cd god-reader
   ```

2. **添加文件**
   ```bash
   # 将所有项目文件复制到仓库目录
   cp -r /path/to/your/local/god-reader/* .
   ```

3. **提交并推送**
   ```bash
   git add .
   git commit -m "Initial commit of God Reader"
   git push origin main
   ```

4. **启用 GitHub Pages**
   - 进入仓库设置页面
   - 点击 "Pages" 选项
   - 在 "Source" 部分，选择分支为 "main"，目录为 "/ (root)"
   - 点击 "Save"
   - 等待几分钟，GitHub Pages 将会部署您的网站

### 方法二：使用 GitHub Desktop

1. **下载并安装** [GitHub Desktop](https://desktop.github.com/)

2. **创建或克隆仓库**
   - 打开 GitHub Desktop
   - 点击 "File" > "New Repository" 或 "Clone Repository"

3. **添加文件**
   - 将项目文件拖拽到 GitHub Desktop 中

4. **提交并推送**
   - 填写提交信息
   - 点击 "Commit to main"
   - 点击 "Push origin"

5. **启用 GitHub Pages**
   - 按照方法一中的步骤 4 操作

## 配置调整

### 1. 更新文件中的 URL
在部署前，需要更新以下文件中的 URL 为您的实际 GitHub Pages URL：

- **reader.html**
  - 搜索 `https://yourusername.github.io/god-reader/` 并替换为您的实际 URL
  - 例如：`https://john-doe.github.io/god-reader/`

- **sitemap.xml**
  - 更新 `<loc>` 标签中的 URL
  - 更新最后的 `Sitemap` URL

- **robots.txt**
  - 更新 `Sitemap` URL

### 2. 自定义域名（可选）
如果您想使用自定义域名：

1. **在 GitHub Pages 设置中添加自定义域名**
   - 进入仓库设置 > Pages
   - 在 "Custom domain" 字段中输入您的域名
   - 点击 "Save"

2. **在域名提供商处添加 DNS 记录**
   - 添加 A 记录指向 GitHub Pages 的 IP 地址：
     - 185.199.108.153
     - 185.199.109.153
     - 185.199.110.153
     - 185.199.111.153
   - 或者添加 CNAME 记录指向 `yourusername.github.io`

3. **创建 CNAME 文件**
   - 在项目根目录创建一个 `CNAME` 文件
   - 内容为您的自定义域名，例如：
     ```
     reader.example.com
     ```

## 性能优化验证

部署后，建议使用以下工具验证网站性能：

1. **Google Lighthouse**
   - 在 Chrome 浏览器中打开网站
   - 按 F12 打开开发者工具
   - 切换到 "Lighthouse" 标签
   - 点击 "Generate report"
   - 目标分数：性能 > 90，可访问性 > 85，最佳实践 > 90

2. **WebPageTest**
   - 访问 [WebPageTest](https://www.webpagetest.org/)
   - 输入您的网站 URL
   - 选择测试位置和浏览器
   - 点击 "Start Test"
   - 目标：加载时间 < 2 秒

3. **GTmetrix**
   - 访问 [GTmetrix](https://gtmetrix.com/)
   - 输入您的网站 URL
   - 点击 "Test your site"
   - 目标：性能评分 > 90%

## 常见问题及解决方案

### 1. 404 页面不显示
- 确保 `404.html` 文件位于仓库根目录
- 清除浏览器缓存后重新访问

### 2. 资源加载失败
- 检查所有资源 URL 是否使用 HTTPS
- 确保文件路径正确
- 验证 CORS 配置

### 3. 性能问题
- 检查是否启用了浏览器缓存
- 验证 CDN 资源是否正确加载
- 检查是否存在未优化的大型资源

### 4. SEO 问题
- 验证 `sitemap.xml` 是否可访问（例如：`https://yourusername.github.io/god-reader/sitemap.xml`）
- 检查 `robots.txt` 是否配置正确（例如：`https://yourusername.github.io/god-reader/robots.txt`）
- 使用 [Google Search Console](https://search.google.com/search-console) 验证网站索引状态

## 维护建议

1. **定期更新**
   - 定期更新依赖库版本
   - 保持代码结构清晰

2. **备份**
   - 定期备份仓库
   - 保存重要配置文件的副本

3. **监控**
   - 使用 Google Search Console 监控网站流量和索引状态
   - 定期检查网站性能

4. **安全**
   - 定期检查依赖库的安全漏洞
   - 保持安全配置更新

## 联系与支持

如果您在部署过程中遇到问题，可以：

- 查看 GitHub Pages [官方文档](https://docs.github.com/en/pages)
- 检查浏览器开发者工具中的错误信息
- 寻求社区支持

---

祝您部署顺利！God Reader 将为您提供优质的阅读体验。