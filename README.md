# metrics-display-config

サーバーに接続されたモニタを夜23:00に自動消灯し、
朝7:00に自動点灯する systemd タイマー設定。

## ファイル配置
`~/.config/systemd/user/`

## 有効化
```bash
systemctl --user daemon-reload
systemctl --user enable --now display-off.timer
systemctl --user enable --now display-on.timer
```

## 確認
```bash
systemctl --user list-timers
systemctl --user status display-off.timer
systemctl --user status display-on.timer
```
