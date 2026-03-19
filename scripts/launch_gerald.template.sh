#!/bin/bash
# Template only — actual script lives in ~/bin/launch_gerald.sh
# Secrets are injected from macOS Keychain at runtime
ANTHROPIC_API_KEY=$(security find-generic-password -s "gerald-anthropic" -w)
TELEGRAM_BOT_TOKEN=$(security find-generic-password -s "gerald-telegram-bot-token" -w)
TELEGRAM_CHAT_ID=$(security find-generic-password -s "gerald-telegram-chat-id" -w)
sudo -u Gerald env -i \
  HOME=/Users/Gerald \
  USER=Gerald \
  LOGNAME=Gerald \
  SHELL=/bin/zsh \
  PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin \
  ANTHROPIC_API_KEY="$ANTHROPIC_API_KEY" \
  TELEGRAM_BOT_TOKEN="$TELEGRAM_BOT_TOKEN" \
  TELEGRAM_CHAT_ID="$TELEGRAM_CHAT_ID" \
  TERM=xterm-256color \
  DNSMASQ_RESOLVER=10.0.0.1 \
  /bin/zsh --login
