#!/data/data/com.termux/files/usr/bin/bash
cd "$(dirname "$0")"
termux-wake-lock
set -a
. ./.env
set +a
while true; do
  until curl -sI https://api.telegram.org > /dev/null; do
    echo "নেট নাই, অপেক্ষা করছি..."
    sleep 10
  done
  python run_bot.py
  echo "বট বন্ধ হয়েছে, ৫ সেকেন্ড পর আবার চালু..."
  sleep 5
done
