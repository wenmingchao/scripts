#!/usr/bin/env bash
set -e

echo "🔍 检查包管理器..."

# 自动检测不同的包管理器（支持 Debian/Ubuntu、CentOS/RHEL、Fedora、Alpine）
if command -v apt &>/dev/null; then
    PKG_INSTALL="apt update -y && apt install -y vim"
elif command -v yum &>/dev/null; then
    PKG_INSTALL="yum install -y vim"
elif command -v dnf &>/dev/null; then
    PKG_INSTALL="dnf install -y vim"
elif command -v apk &>/dev/null; then
    PKG_INSTALL="apk add --no-cache vim"
else
    echo "❌ 未检测到支持的包管理器（apt/yum/dnf/apk）"
    exit 1
fi

echo "📦 安装 Vim..."
bash -c "$PKG_INSTALL"

# 识别真正的 home 目录
if [ "$SUDO_USER" ]; then
    USER_HOME=$(eval echo "~$SUDO_USER")
else
    USER_HOME="$HOME"
fi

echo "🧩 将配置写入: $USER_HOME/.vimrc"

cat > "$USER_HOME/.vimrc" <<'EOF'
" ===========================================================
"  Vim 基础配置文件 (~/.vimrc)
"  作者: 自动生成
"  功能: 提升编辑体验，适合服务器与开发环境
" ===========================================================

" ----------------------------
" 基础行为设置
" ----------------------------
set nocompatible          " 禁用与老式 vi 的兼容模式，启用更强大的 Vim 功能
set number                " 显示行号
syntax on                 " 启用语法高亮

" ----------------------------
" 缩进与制表符
" ----------------------------
set tabstop=4             " Tab 显示为 4 个空格
set shiftwidth=4          " 自动缩进宽度为 4 个空格
set expandtab             " 将 Tab 自动转换为空格
set autoindent            " 自动继承上一行的缩进
set smartindent           " 根据语法自动判断缩进

" ----------------------------
" 搜索优化
" ----------------------------
set hlsearch              " 高亮显示搜索结果
set incsearch             " 输入时即时匹配
set ignorecase            " 搜索时忽略大小写
set smartcase             " 若包含大写字母则区分大小写

" ----------------------------
" 编辑体验增强
" ----------------------------
set showcmd               " 在状态栏显示当前命令
set cursorline            " 高亮当前行
set ruler                 " 在右下角显示光标位置
set laststatus=2          " 总是显示状态栏
set termguicolors         " 启用真彩色支持（更好配色）
set backspace=indent,eol,start " 改进退格键行为
set clipboard=unnamedplus " 让 Vim 使用系统剪贴板
set scrolloff=5           " 光标距离顶部或底部保持 5 行
set showmatch             " 高亮匹配的括号

" ----------------------------
" 文件编码与保存
" ----------------------------
set encoding=utf-8                 " 内部使用 UTF-8 编码
set fileencodings=utf-8,gbk,latin1 " 读取文件时尝试的编码顺序

" ----------------------------
" 界面外观与性能
" ----------------------------
set showmode              " 显示当前模式（如 INSERT）
set confirm               " 文件修改后离开时询问是否保存
set visualbell            " 用视觉提示代替蜂鸣提示
EOF

# 可选：如果 root 用户也需要 vim 配置
[ "$USER_HOME" != "/root" ] && cp "$USER_HOME/.vimrc" /root/.vimrc 2>/dev/null || true

echo "✅ Vim 已安装并配置完成！"
vim --version | head -n 1