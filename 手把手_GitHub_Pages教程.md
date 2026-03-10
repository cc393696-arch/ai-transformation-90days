# 🖐️ 手把手 GitHub Pages 教程
## （跟着做，10分钟搞定）

## 📱 第一步：打开浏览器

1. **访问 GitHub**: https://github.com
2. **登录**你的账号（用户名应该是 `CC393696-arch`）

---

## 🏗️ 第二步：创建仓库（如果还没有）

### 情况A：如果已经有仓库
直接进入下一步

### 情况B：如果没有仓库，点击创建
1. 点击右上角 **"+"** → **"New repository"**
2. 填写信息：
   - **Repository name**: `ai-transformation-90days`
   - **Description**: `90天AI转型学习记录与项目`（可选）
   - 选择 **Public**（公开）
   - **不要**勾选 "Initialize this repository with a README"（因为本地已有）
3. 点击 **"Create repository"**

---

## 💻 第三步：回到终端，推送代码

在终端中执行：

```bash
# 1. 进入项目目录
cd ~/ai-transformation

# 2. 运行部署脚本
./deploy_to_github_pages.sh
```

脚本会一步步引导你。遇到选择时：
- 大部分按 `y` 或回车确认
- 如果问是否提交更改，按 `y`
- 如果问是否推送，按 `y`

---

## ⚙️ 第四步：关键！启用 GitHub Pages

### 这是最重要的一步！

1. **回到浏览器**，进入你的仓库：
   ```
   https://github.com/CC393696-arch/ai-transformation-90days
   ```

2. **点击顶部菜单的 "Settings"**（设置）

3. **在左侧找到 "Pages"** 并点击

4. **配置部署源**：
   - **Source**: 选择 **"Deploy from a branch"**
   - **Branch**: 选择 **"main"**（如果看不到main就选master）
   - **Folder**: 选择 **"/docs"**
   
   <img src="https://docs.github.com/assets/cb-11427/images/help/pages/select-source.png" width="500">

5. **点击 "Save"**（保存）

---

## ⏳ 第五步：等待部署

1. **等待1-2分钟**，GitHub会自动构建网站
2. **刷新页面**，你会看到：
   ```
   Your site is live at https://CC393696-arch.github.io/ai-transformation-90days/
   ```

3. **点击这个链接**，打开你的博客！

---

## ✅ 第六步：验证成功

当你访问：
```
https://CC393696-arch.github.io/ai-transformation-90days/
```

应该看到：
- ✅ 漂亮的博客页面
- ✅ "开始我的90天AI转型之旅" 文章
- ✅ 正常的颜色和布局
- ✅ 响应式设计（手机也能看）

---

## 🚨 常见问题解决

### 问题1：找不到 "Settings" 或 "Pages"
- 确认你登录了正确的账号
- 确认你在正确的仓库页面
- 如果你不是仓库所有者，可能没有权限

### 问题2：部署失败或显示404
**等待3分钟再刷新**
GitHub Pages需要时间构建，首次部署可能较慢

### 问题3：样式显示异常
1. 按 **F12** 打开开发者工具
2. 查看 **Console**（控制台）标签页
3. 如果有红色错误信息，截图问我

### 问题4：URL不正确
- 确保仓库名正确：`ai-transformation-90days`
- 确保用户名正确：`CC393696-arch`
- URL格式：`https://用户名.github.io/仓库名/`

---

## 🔄 以后如何更新博客

### 方法1：使用快速脚本（推荐）
```bash
cd ~/ai-transformation
./update_blog.sh
```

### 方法2：手动更新
```bash
# 1. 编辑博客内容
# 编辑 docs/index.html 或创建新文件

# 2. 提交更改
cd ~/ai-transformation
git add docs/
git commit -m "更新博客内容"

# 3. 推送到GitHub
git push

# 4. 等待1分钟，自动更新
```

---

## 📱 分享你的成果

### 分享链接：
```
https://CC393696-arch.github.io/ai-transformation-90days/
```

### 分享文案（供参考）：
> 🚀 今天完成了第1天AI转型学习，还搭建了自己的技术博客！
> 
> 学习内容：
> ✅ Python环境配置
> ✅ 数据科学库安装  
> ✅ GitHub配置
> ✅ 技术博客创建
> 
> 博客地址：https://CC393696-arch.github.io/ai-transformation-90days/
> 
> #AI转型 #Python学习 #技术博客 #GitHubPages

---

## 🎯 你的第1天任务完成度

### 已完成：
✅ 任务1: Python环境配置  
✅ 任务2: 数据科学库安装  
✅ 任务3: GitHub配置  
🔄 任务4: 技术博客创建（**内容已完成，发布正在进行**）

### 当前状态：
博客**内容已100%完成**，只需要在GitHub上点几下按钮就能发布！

---

## 🍋 Miss Lemon的特别提醒

### 不要害怕犯错！
- 如果点错了，可以重新配置
- 如果URL不对，可以修改
- 如果样式有问题，可以修复

### 记住关键点：
1. **Settings → Pages → 选择 /docs 文件夹 → Save**
2. **等待1-2分钟**让GitHub构建
3. **访问 `https://用户名.github.io/仓库名/`**

### 遇到问题怎么办？
1. **截图错误信息**
2. **复制错误文本**
3. **问我！** 我会一步步帮你解决

---

## 🎉 庆祝时刻

当你看到自己的博客上线时：

1. **截图保存**这个重要时刻
2. **在日历上标记 ✅** 第1天完成
3. **给自己一个小奖励**（喝杯茶、吃块巧克力）
4. **晚上10点前向我汇报**这个成果！

---

## 💪 立即行动清单

### 现在马上做：
1. [ ] 打开浏览器，访问 GitHub
2. [ ] 登录账号 `CC393696-arch`
3. [ ] 进入仓库 `ai-transformation-90days`
4. [ ] 点击 Settings → Pages
5. [ ] 配置 Source: /docs 文件夹
6. [ ] 点击 Save
7. [ ] 等待1分钟，访问你的博客！

### 预计用时：5-10分钟
### 难度：⭐（非常简单）

---

## 📞 紧急求助

如果卡在任何一步，**立即**：
1. 截图当前页面
2. 复制错误信息
3. 发给我，我会手把手教你

**记住：** 每个人第一次用GitHub Pages都会有点困惑，这完全正常！

---

**🍋 加油！我在等你分享博客链接的好消息！**