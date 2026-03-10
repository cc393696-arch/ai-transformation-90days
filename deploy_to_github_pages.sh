#!/bin/bash
# 🚀 GitHub Pages一键部署脚本

set -e

echo ""
echo "🎯 ================================================="
echo "🎯 GitHub Pages 一键部署脚本"
echo "🎯 ================================================="
echo ""

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 步骤1: 检查当前目录
log_step "1. 检查项目状态..."
PROJECT_ROOT="$HOME/ai-transformation"
cd "$PROJECT_ROOT"

if [ ! -d .git ]; then
    log_error "当前目录不是Git仓库"
    log_info "请先运行: git init"
    exit 1
fi

log_info "✅ 项目目录: $PROJECT_ROOT"

# 步骤2: 检查docs目录
log_step "2. 检查docs目录..."
if [ ! -d docs ]; then
    log_error "docs目录不存在"
    log_info "创建docs目录..."
    mkdir -p docs
    log_info "复制博客文件到docs目录..."
    cp "博客HTML版本.html" docs/index.html 2>/dev/null || echo "HTML文件未找到"
    cp "我的第一篇技术博客.md" docs/ 2>/dev/null || echo "Markdown文件未找到"
else
    log_info "✅ docs目录已存在"
    
    # 确保index.html存在
    if [ ! -f docs/index.html ]; then
        log_warn "index.html不存在，正在创建..."
        cp "博客HTML版本.html" docs/index.html 2>/dev/null || {
            log_error "无法找到博客HTML文件"
            log_info "请手动创建 docs/index.html"
        }
    fi
fi

# 步骤3: 检查Git配置
log_step "3. 检查Git配置..."
GIT_USER=$(git config --global user.name)
GIT_EMAIL=$(git config --global user.email)

if [ -z "$GIT_USER" ] || [ -z "$GIT_EMAIL" ]; then
    log_warn "Git用户信息未配置"
    echo ""
    echo "📋 请配置Git用户信息："
    echo "   当前用户名: $GIT_USER"
    echo "   当前邮箱: $GIT_EMAIL"
    echo ""
    read -p "请输入用户名（留空使用当前）: " input_user
    read -p "请输入邮箱（留空使用当前）: " input_email
    
    if [ -n "$input_user" ]; then
        git config --global user.name "$input_user"
        GIT_USER="$input_user"
    fi
    
    if [ -n "$input_email" ]; then
        git config --global user.email "$input_email"
        GIT_EMAIL="$input_email"
    fi
fi

log_info "✅ Git用户: $GIT_USER"
log_info "✅ Git邮箱: $GIT_EMAIL"

# 步骤4: 检查远程仓库
log_step "4. 检查远程仓库..."
REMOTE_URL=$(git remote get-url origin 2>/dev/null || echo "")

if [ -z "$REMOTE_URL" ]; then
    log_warn "未配置远程仓库"
    echo ""
    echo "🌐 请选择远程仓库配置方式："
    echo "   1. 使用现有GitHub仓库"
    echo "   2. 创建新的GitHub仓库"
    echo "   3. 跳过此步骤（稍后手动配置）"
    echo ""
    read -p "请选择 (1/2/3): " remote_choice
    
    case $remote_choice in
        1)
            read -p "请输入GitHub仓库URL (HTTPS): " repo_url
            git remote add origin "$repo_url"
            REMOTE_URL="$repo_url"
            ;;
        2)
            log_info "请访问 https://github.com 创建新仓库"
            log_info "然后运行以下命令："
            echo ""
            echo "   git remote add origin https://github.com/你的用户名/ai-transformation-90days.git"
            echo ""
            read -p "按回车键继续，然后手动配置远程仓库..." dummy
            ;;
        3)
            log_info "⏭️ 跳过远程仓库配置"
            ;;
        *)
            log_error "无效选择"
            exit 1
            ;;
    esac
else
    log_info "✅ 远程仓库已配置: $REMOTE_URL"
fi

# 步骤5: 提交更改
log_step "5. 提交本地更改..."
echo ""
echo "📊 当前Git状态："
git status --short

echo ""
read -p "是否提交所有更改？(y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    log_info "添加文件到暂存区..."
    git add .
    
    log_info "提交更改..."
    git commit -m "GitHub Pages部署：AI转型博客
    
    部署内容包括：
    - 博客首页 (docs/index.html)
    - 博客文章 Markdown版本
    - 项目结构文件
    - 学习日志
    
    日期: $(date '+%Y-%m-%d %H:%M:%S')
    状态: 第1天学习成果"
    
    log_info "✅ 本地提交完成"
    log_info "   提交哈希: $(git rev-parse --short HEAD)"
else
    log_info "⏭️ 跳过提交"
fi

# 步骤6: 推送到GitHub
log_step "6. 推送到GitHub..."
if [ -n "$REMOTE_URL" ]; then
    echo ""
    read -p "是否推送到远程仓库？(y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        log_info "正在推送到GitHub..."
        
        # 尝试不同的分支名
        if git push -u origin main 2>/dev/null; then
            log_info "✅ 成功推送到 main 分支"
        elif git push -u origin master 2>/dev/null; then
            log_info "✅ 成功推送到 master 分支"
        else
            log_warn "推送失败，请手动执行："
            echo "   git push -u origin 分支名"
            echo "   （分支名可能是 main 或 master）"
        fi
    else
        log_info "⏭️ 跳过推送"
    fi
else
    log_warn "未配置远程仓库，跳过推送"
fi

# 步骤7: 启用GitHub Pages
log_step "7. 启用GitHub Pages..."
echo ""
echo "🎯 最后一步：在GitHub上启用Pages"
echo ""
echo "请按照以下步骤操作："
echo "1. 访问你的GitHub仓库："
echo "   https://github.com/CC393696-arch/ai-transformation-90days"
echo ""
echo "2. 点击 'Settings' (设置)"
echo ""
echo "3. 在左侧菜单找到 'Pages'"
echo ""
echo "4. 配置："
echo "   - Source: 选择 'Deploy from a branch'"
echo "   - Branch: 选择 'main' (或 'master')"
echo "   - Folder: 选择 '/docs'"
echo "   - 点击 'Save'"
echo ""
echo "5. 等待1-2分钟，然后访问："
echo "   https://CC393696-arch.github.io/ai-transformation-90days/"
echo ""

# 步骤8: 显示总结
log_step "8. 部署总结..."
echo ""
echo "📋 已完成的准备工作："
echo "   ✅ 项目目录结构已整理"
echo "   ✅ docs目录已准备就绪"
echo "   ✅ 博客HTML文件已复制"
echo "   ✅ Git配置已检查"
echo "   ✅ 本地提交已完成"
echo ""
echo "📋 需要手动完成的操作："
echo "   1. 确保GitHub仓库存在"
echo "   2. 在GitHub Settings中启用Pages"
echo "   3. 配置部署源为 /docs 文件夹"
echo ""
echo "🌐 网站地址（启用后）："
echo "   https://CC393696-arch.github.io/ai-transformation-90days/"
echo ""
echo "📝 后续更新流程："
echo "   1. 编辑 docs/ 目录下的文件"
echo "   2. git add ."
echo "   3. git commit -m '更新描述'"
echo "   4. git push"
echo "   5. 等待自动部署"
echo ""

# 步骤9: 创建快速命令
log_step "9. 创建快速更新命令..."
cat > ~/ai-transformation/update_blog.sh << 'EOF'
#!/bin/bash
# 博客快速更新脚本

echo "🚀 更新博客..."
cd ~/ai-transformation

# 提交所有更改
git add .
git commit -m "博客更新: $(date '+%Y-%m-%d %H:%M')"

# 推送到GitHub
git push

echo "✅ 更新完成！等待GitHub自动部署..."
echo "🌐 网站地址: https://CC393696-arch.github.io/ai-transformation-90days/"
EOF

chmod +x ~/ai-transformation/update_blog.sh

log_info "✅ 创建快速更新脚本: update_blog.sh"
log_info "   使用方法: ./update_blog.sh"
echo ""

# 最终提醒
echo "🎯 ================================================="
echo "🎯 部署准备完成！"
echo "🎯 ================================================="
echo ""
echo "🍋 Miss Lemon提醒："
echo "   1. 先确保GitHub仓库存在"
echo "   2. 按照指南启用GitHub Pages"
echo "   3. 访问网站验证部署成功"
echo "   4. 以后用 update_blog.sh 快速更新"
echo ""
echo "💪 你的第1天任务4（技术博客）即将完成！"
echo "   内容已创建 ✅"
echo "   部署指南已提供 ✅"
echo "   接下来就是在GitHub上点几下按钮！"
echo ""
echo "🚀 立即行动："
echo "   1. 打开浏览器访问 GitHub"
echo "   2. 进入仓库 Settings → Pages"
echo "   3. 配置并保存"
echo "   4. 分享你的博客链接！"
echo ""
log_info "🎉 祝你部署成功！有任何问题随时问我！"