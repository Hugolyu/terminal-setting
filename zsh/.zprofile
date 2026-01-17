# ===== 🛡️ Neovim Protection =====
[[ -n "$NVIM" ]] && return

# ===== 🍺 Homebrew Configuration =====
eval "$(/opt/homebrew/bin/brew shellenv)"

# ===== 🇨🇳 Mirror Configuration =====
# pip mirror
export HOMEBREW_PIP_INDEX_URL="https://pypi.tuna.tsinghua.edu.cn/simple"

# Homebrew mirrors
export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.ustc.edu.cn/homebrew-bottles"
