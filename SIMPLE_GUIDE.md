# 📖 完全自动化部署指南

## 你好！这是一步步操作指南

---

## 🎯 目标

将你的 AI 工具联盟营销网站部署到互联网上，开始赚钱！

---

## 📋 步骤 1：获取 GitHub Token（2 分钟）

1. **打开浏览器访问：**
   ```
   https://github.com/settings/tokens
   ```

2. **点击按钮：**
   - 点击 "Generate new token (classic)"（右上角）

3. **填写表单：**
   - Note: 填写 "AI Tools Website"
   - Expiration: 选择 "No expiration" 或 90 天
   
4. **选择权限：**
   - 勾选 `repo`（全部选中）
   
5. **生成 Token：**
   - 滚动到底部
   - 点击 "Generate token"
   - **复制生成的 Token**（以 `ghp_` 开头）
   - ⚠️ 这个 Token 只显示一次，请立即复制保存！

---

## 📋 步骤 2：运行部署脚本（1 分钟）

### 方式 A：在终端运行

```bash
# 1. 进入目录
cd /Users/algea/workspace/ai-tools-landing

# 2. 运行自动化部署脚本
./auto-deploy.sh
```

### 方式 B：直接输入（如果你不想用脚本）

```bash
# 1. 设置环境变量（替换 YOUR_TOKEN 为你的 Token）
export GITHUB_TOKEN=ghp_你的_token 这里
export GITHUB_USERNAME=你的 GitHub 用户名

# 2. 运行部署
cd /Users/algea/workspace/ai-tools-landing
./auto-deploy.sh
```

### 方式 C：一次性运行（最简单）

```bash
cd /Users/algea/workspace/ai-tools-landing
GITHUB_TOKEN="ghp_你的_token" GITHUB_USERNAME="你的用户名" ./auto-deploy.sh
```

---

## 📋 步骤 3：启用 GitHub Pages（30 秒）

部署完成后：

1. **访问你的仓库设置：**
   ```
   https://github.com/你的用户名/ai-tools-landing/settings/pages
   ```

2. **配置 Pages：**
   - Source: 选择 "main"
   - Branch: 选择 "main"
   - Folder: 选择 "/(root)"
   - 点击 "Save"

3. **等待 30 秒**

4. **访问你的网站：**
   ```
   https://你的用户名.github.io/ai-tools-landing/
   ```

---

## 📋 步骤 4：注册联盟计划（5-10 分钟）

### 快速注册链接（按优先级排序）

**优先级 1 - 立即注册：**
- Jasper AI: https://jasper.ai/affiliates
- Copy.ai: https://www.copy.ai/affiliates
- Gamma: https://www.gamma.app/affiliates
- ElevenLabs: https://elevenlabs.io/partners
- Codeium: https://codeium.com/affiliate

**注册时记得填写：**
- Website: 你的用户名.github.io/ai-tools-landing

---

## 📋 步骤 5：配置联盟链接（2 分钟）

### 方法 1：手动替换

1. 打开 `index.html`
2. 搜索 `[AFFILIATE_LINK_`
3. 逐个替换为你的实际联盟链接

### 方法 2：使用配置脚本

```bash
# 编辑配置脚本中的链接
cd /Users/algea/workspace/ai-tools-landing
nano configure_links.py  # 或 vim

# 修改 AFFILIATE_LINKS 字典中的链接
# 然后运行：
python configure_links.py

# 重新部署
git add .
git commit -m "Added affiliate links"
git push
```

---

## 💰 开始赚钱！

你的网站现在已经在线了！

### 推广方式：

1. **SEO** - 提交到 Google Search Console
2. **社交媒体** - 在 Twitter/LinkedIn 分享
3. **Quora** - 回答 AI 相关问题并分享你的网站
4. **Reddit** - 在 r/artificial, r/MachineLearning 分享

---

## 📊 预期收益

| 月份 | 预估流量 | 预估转化率 | 预估收益 |
|------|----------|------------|----------|
| 第 1 月 | 100-200 | 1-2% | $5-20 |
| 第 3 月 | 500-1000 | 2-3% | $50-100 |
| 第 6 月 | 2000+ | 3-4% | $200-500+ |

---

## ❓ 常见问题

### Q: 我不会编程，如何修改文件？
A: 使用任何文本编辑器（TextEdit, Notepad）打开文件，替换链接后保存。

### Q: 联盟计划被拒绝了怎么办？
A: 优先选择那些"立即批准"的计划，如 Codeium、StockPhotos AI 等。

### Q: 如何知道有人点击了我的链接？
A: 每个联盟计划都有后台，可以看到点击和转化数据。

---

**祝你好运！🚀**
