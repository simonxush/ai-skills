#!/bin/bash

# ==============================================================================
# 脚本名称: verify.sh
# 作用描述: 验证代码库的 Vapor Mode 规范性、TypeScript 类型安全以及 Astro 构建状态。
#           这是 Agent 实现闭环自我纠错的关键环节。
# ==============================================================================

echo "🔍 [Agent Verify] 正在启动代码库多重验证协议..."

# 1. 依赖检查
if [ ! -d "node_modules" ]; then
  echo "📦 未检测到 node_modules，正在自动安装依赖..."
  npm install
fi

# 2. 幻觉扫描器 (反面模式检查)
# 大模型经常会凭借肌肉记忆写出旧版 Vue 或不兼容的库，我们在这里物理拦截它。
echo "🛡️ 正在扫描违禁 API 与遗留架构模式..."

FORBIDDEN_PATTERNS=(
  "import { h }"
  "from 'pinia'"
  "from \"pinia\""
  "defineComponent"
  "toRefs("
  "<style"
)

HAS_ERROR=0

for pattern in "${FORBIDDEN_PATTERNS[@]}"; do
  # 递归扫描 src 目录，忽略错误输出
  MATCHES=$(grep -rn "$pattern" src/ 2>/dev/null)
  if [ -n "$MATCHES" ]; then
    echo "❌ 错误: 检测到违禁模式 '$pattern'"
    echo "$MATCHES"
    HAS_ERROR=1
  fi
done

if [ $HAS_ERROR -eq 1 ]; then
  echo ""
  echo "🛑 [AGENT INSTRUCTION]: 你的代码违反了架构约束！"
  echo "💡 修复指南:"
  echo "  - 严禁使用虚拟 DOM API (如 h 函数) 和 Options API。"
  echo "  - 严禁使用 Pinia，必须替换为 Nano Stores (@nanostores/vue)。"
  echo "  - 严禁使用 toRefs，请使用 Vue 3.5+ 的原生响应式 Props 解构。"
  echo "  - 严禁写自定义 <style>，请纯用 Tailwind CSS 类名。"
  echo "👉 请立即修复上述文件，然后重新运行此脚本。"
  exit 1
fi
echo "✅ 幻觉扫描通过：未发现违禁模式。"

# 3. TypeScript 严格类型检查
echo "ʦ 正在运行 vue-tsc 类型检查..."
# 加上 --noEmit 只做类型检查不生成文件
if npx vue-tsc --noEmit; then
    echo "✅ TypeScript 类型检查通过。"
else
    echo "❌ [AGENT INSTRUCTION]: 检测到 TypeScript 类型错误！"
    echo "👉 请仔细阅读上方的报错堆栈，修复类型不匹配或未定义的问题，然后重试。"
    exit 1
fi

# 4. Astro 生产环境构建预演
# 这一步能捕捉到所有 SSR 渲染错误和 Astro 路由组装错误
echo "🚀 正在执行 Astro 生产构建预演..."
if npx astro build; then
    echo "=============================================================================="
    echo "🎉 [Agent Verify] 验证圆满完成！代码已达到生产级可用状态。"
    echo "=============================================================================="
    exit 0
else
    echo "❌ [AGENT INSTRUCTION]: Astro 构建失败！"
    echo "👉 可能是你在 Astro 文件中混入了客户端专用的全局变量 (如 window/document)，"
    echo "   或者组件没有正确使用 client:load 指令。请排查错误并修复。"
    exit 1
fi