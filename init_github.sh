#!/bin/bash
# 🚀 AI转型GitHub仓库初始化脚本

set -e

echo ""
echo "🎯 ================================================="
echo "🎯 AI转型90天计划 - GitHub仓库初始化"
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

# 步骤1: 检查Git配置
log_step "1. 检查Git配置..."

check_git_config() {
    echo "检查Git用户配置..."
    
    if git config --global user.name &> /dev/null; then
        local username=$(git config --global user.name)
        log_info "✅ Git用户名: $username"
    else
        log_warn "❌ Git用户名未配置"
        read -p "请输入Git用户名: " git_name
        git config --global user.name "$git_name"
        log_info "✅ 已设置Git用户名: $git_name"
    fi
    
    if git config --global user.email &> /dev/null; then
        local useremail=$(git config --global user.email)
        log_info "✅ Git邮箱: $useremail"
    else
        log_warn "❌ Git邮箱未配置"
        read -p "请输入Git邮箱: " git_email
        git config --global user.email "$git_email"
        log_info "✅ 已设置Git邮箱: $git_email"
    fi
    
    echo ""
    echo "📋 Git配置摘要:"
    echo "   用户名: $(git config --global user.name)"
    echo "   邮箱: $(git config --global user.email)"
    echo "   编辑器: $(git config --global core.editor 2>/dev/null || echo 'vim')"
    echo ""
}

check_git_config

# 步骤2: 检查SSH密钥
log_step "2. 检查SSH密钥配置..."

check_ssh_key() {
    echo "检查SSH密钥..."
    
    if [ -f ~/.ssh/id_rsa.pub ]; then
        log_info "✅ SSH密钥已存在"
        echo "公钥指纹:"
        ssh-keygen -lf ~/.ssh/id_rsa.pub
    else
        log_warn "❌ SSH密钥未找到"
        read -p "是否生成新的SSH密钥？(y/n): " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            ssh-keygen -t rsa -b 4096 -C "$(git config --global user.email)"
            log_info "✅ SSH密钥生成完成"
            
            echo ""
            echo "📋 下一步操作:"
            echo "1. 复制公钥内容:"
            echo "   cat ~/.ssh/id_rsa.pub"
            echo ""
            echo "2. 添加到GitHub:"
            echo "   访问: https://github.com/settings/keys"
            echo "   点击 'New SSH key'"
            echo "   粘贴公钥内容"
        else
            log_info "⏭️  跳过SSH密钥生成，使用HTTPS方式"
        fi
    fi
    echo ""
}

check_ssh_key

# 步骤3: 初始化本地仓库
log_step "3. 初始化本地Git仓库..."

PROJECT_ROOT="$HOME/ai-transformation"
cd "$PROJECT_ROOT"

if [ ! -d .git ]; then
    log_info "初始化Git仓库..."
    git init
    
    # 创建.gitignore
    cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg

# Virtual Environment
venv/
env/
ENV/

# IDE
.vscode/
.idea/
*.swp
*.swo

# Jupyter
.ipynb_checkpoints/

# Data files
*.csv
*.xlsx
*.pkl
*.h5
*.npy

# Logs
logs/
*.log

# OS
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# Temporary files
*.tmp
*.temp

# Output
output/
*.pdf
*.png
*.jpg
*.jpeg
*.gif
EOF
    
    # 创建初始提交
    git add .
    git commit -m "初始提交: AI转型90天计划开始
    
    - 项目结构初始化
    - 学习计划文档
    - 第1天任务清单
    - 学习日志系统
    
    日期: $(date '+%Y-%m-%d')
    状态: 第1天开始"
    
    log_info "✅ 本地仓库初始化完成"
    log_info "   提交哈希: $(git rev-parse --short HEAD)"
else
    log_info "✅ 本地仓库已存在"
    log_info "   当前分支: $(git branch --show-current)"
fi

echo ""

# 步骤4: 配置远程仓库
log_step "4. 配置远程GitHub仓库..."

echo "📋 请完成以下GitHub操作:"
echo ""
echo "1. 访问 https://github.com"
echo "2. 登录你的账号"
echo "3. 创建新仓库:"
echo "   仓库名: ai-transformation-90days"
echo "   描述: 90天AI转型学习记录与项目"
echo "   公开仓库"
echo "   初始化README.md (可选)"
echo ""
echo "4. 获取仓库地址 (SSH或HTTPS)"
echo ""
echo "   SSH地址示例: git@github.com:用户名/ai-transformation-90days.git"
echo "   HTTPS地址示例: https://github.com/用户名/ai-transformation-90days.git"
echo ""

read -p "是否已创建GitHub仓库？(y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "请选择连接方式:"
    echo "1. SSH (推荐，需要配置SSH密钥)"
    echo "2. HTTPS (简单，每次需要输密码)"
    echo ""
    read -p "选择连接方式 (1或2): " connection_type
    
    if [ "$connection_type" = "1" ]; then
        read -p "请输入SSH地址: " remote_url
        git remote add origin "$remote_url"
        log_info "✅ SSH远程仓库配置完成"
    elif [ "$connection_type" = "2" ]; then
        read -p "请输入HTTPS地址: " remote_url
        git remote add origin "$remote_url"
        log_info "✅ HTTPS远程仓库配置完成"
    else
        log_warn "⚠️  未选择有效方式，跳过远程配置"
    fi
else
    log_info "⏭️  跳过远程配置，稍后手动设置"
fi

echo ""

# 步骤5: 显示状态与下一步
log_step "5. Git状态与下一步操作..."

echo "📊 当前Git状态:"
git status --short

echo ""
echo "🔄 本地分支:"
git branch -v

echo ""
if git remote | grep -q origin; then
    echo "🌐 远程仓库配置:"
    git remote -v
    echo ""
    echo "🚀 推送命令:"
    echo "   git push -u origin main"
    
    read -p "是否现在推送到远程仓库？(y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git push -u origin main
        if [ $? -eq 0 ]; then
            log_info "✅ 成功推送到GitHub!"
        else
            log_warn "⚠️  推送失败，请检查网络或权限"
        fi
    fi
else
    echo "📋 手动推送步骤:"
    echo "1. 创建GitHub仓库后，运行:"
    echo "   git remote add origin <仓库地址>"
    echo "2. 推送代码:"
    echo "   git push -u origin main"
fi

echo ""
echo "🎯 ================================================="
echo "🎯 GitHub配置完成！"
echo "🎯 ================================================="
echo ""
echo "📁 本地仓库: $PROJECT_ROOT"
echo "📊 Git状态: $(git status --short | wc -l) 个变更"
echo ""
echo "💡 后续操作建议:"
echo "1. 每日提交学习进展"
echo "2. 使用有意义的提交信息"
echo "3. 定期同步到远程仓库"
echo "4. 使用分支管理不同项目"
echo ""
echo "🍋 Miss Lemon提醒:"
echo "   GitHub是你的技术名片，认真对待每一次提交！"
echo ""

# 显示常用Git命令
echo "🔧 常用Git命令速查:"
echo "   添加文件: git add <文件>"
echo "   提交更改: git commit -m '描述'"
echo "   查看状态: git status"
echo "   查看历史: git log --oneline --graph"
echo "   推送到远程: git push"
echo "   拉取更新: git pull"
echo "   创建分支: git checkout -b <分支名>"
echo "   合并分支: git merge <分支名>"
echo "   撤销更改: git checkout -- <文件>"
echo ""

log_info "🎉 GitHub配置完成！开始你的AI转型之旅吧！"