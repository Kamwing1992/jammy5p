#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive

# 安装 locales 和轻量中文字体（如果编桌面版想要更好的中文渲染，可把 fonts-wqy-microhei 换成 fonts-noto-cjk）
apt-get update
apt-get install -y --no-install-recommends locales fonts-noto-cjk

# 启用英文 UTF-8 与中文 UTF-8 / GBK 字符集
sed -i -E 's/^# *(en_US\.UTF-8|zh_CN\.UTF-8|zh_CN\.GBK)/\1/' /etc/locale.gen
locale-gen

# 默认系统语言保持英文，同时完整支持 zh_CN 中文解析
update-locale LANG=zh_CN.UTF-8 LANGUAGE=zh_CN:en

# 清理 apt 缓存，避免 Armbian 后续 hook 报目录非空警告
apt-get clean
rm -rf /var/lib/apt/lists/*
