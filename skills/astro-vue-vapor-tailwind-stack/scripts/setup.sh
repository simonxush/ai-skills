#!/bin/bash

# ==============================================================================
# 脚本名称: setup.sh
# 作用描述: 一键初始化 Astro + Vue 3.5 (Vapor) + Tailwind + Nano Stores 运行环境
# ==============================================================================

# 设置严格模式：遇到任何错误立刻退出脚本
set -e

echo "🚀 [Agent Setup] 正在初始化 Vue Vapor Agent Stack 环境..."

# 1. 检查 package.json 是否存在 (确保在项目根目录运行)
if [ ! -f "package.json" ]; then
  echo "❌ 错误: 未找到 package.json！请确保你在 Astro 项目的根目录下运行此脚本。"
  echo "💡 提示: 如果你还没有创建项目，请先运行 'npm create astro@latest my-app'"
  exit 1
fi

# 2. 添加 Astro 官方集成 (Vue 和 Tailwind)
# 使用 -y 参数自动确认，防止交互式提示打断 Agent 的执行流
echo "📦 正在注入 Astro 集成 (Vue, TailwindCSS)..."
npx astro add vue tailwind -y

# 3. 强制升级 Vue 到 3.5+ (Vapor 模式和解构响应式的硬性要求)
echo "⬆️ 正在确保 Vue 版本为 3.5 或更高..."
npm install vue@latest @vitejs/plugin-vue@latest

# 4. 安装状态管理库 Nano Stores
echo "🧠 正在安装 Nano Stores (跨岛屿状态管理)..."
npm install nanostores @nanostores/vue

# 5. 构建标准目录结构
echo "📂 正在创建架构所需的标准目录..."
mkdir -p src/components
mkdir -p src/layouts
mkdir -p src/pages
mkdir -p src/stores

echo "=============================================================================="
echo "✅ [Agent Setup] 环境初始化完成！"
echo "✅ Tailwind CSS 已配置。"
echo "✅ Vue 3.5+ 已就绪 (请在组件中使用 <script setup vapor> 激活 Vapor 模式)。"
echo "✅ Nano Stores 已准备好作为状态桥梁。"
echo "=============================================================================="