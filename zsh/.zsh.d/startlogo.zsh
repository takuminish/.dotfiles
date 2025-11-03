# ======================================
# 起動時ロゴ表示
# ======================================

# Aqours Forever アスキーアート表示関数
show_startup_logo() {
    local logo_color="${fg[cyan]}"
    local color_reset="${reset_color}"
    
    echo "${logo_color}    _                              _____ ${color_reset}"
    echo "${logo_color}   / \   __ _  ___  _   _ _ __ ___|  ___|__  _ __ _____   _____ _ __ ${color_reset}"
    echo "${logo_color}  / _ \ / _\` |/ _ \| | | | '__/ __| |_ / _ \| '__/ _ \ \ / / _ \ '__| ${color_reset}"
    echo "${logo_color} / ___ \ (_| | (_) | |_| | |  \__ \  _| (_) | | |  __/\ V /  __/ | ${color_reset}"
    echo "${logo_color}/_/   \_\__, |\___/ \__,_|_|  |___/_|  \___/|_|  \___| \_/ \___|_| ${color_reset}"
    echo "${logo_color}           |_| ${color_reset}"
}

# ======================================
# 起動時実行
# ======================================

# ロゴを表示
show_startup_logo
