#!/data/data/com.termux/files/usr/bin/bash
pkg install tmux termux-api curl -y
cd "$(dirname "$0")"
if [ ! -f .env ]; then
  read -s -p "BOT_TOKEN: " T; echo
  printf 'BOT_TOKEN=%s\n' "$T" > .env
  chmod 600 .env
fi
chmod +x run24.sh
mkdir -p ~/.termux/boot
printf '#!/data/data/com.termux/files/usr/bin/bash\ntermux-wake-lock\ntmux new-session -d -s bot "%s/run24.sh"\n' "$PWD" > ~/.termux/boot/start-bot.sh
chmod +x ~/.termux/boot/start-bot.sh
tmux kill-session -t bot 2>/dev/null
tmux new -s bot "$PWD/run24.sh"
