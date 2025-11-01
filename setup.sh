#!/bin/bash

mkdir -p ~/.config/systemd/user
ln -sf "$(pwd)/systemd/display-off.service" ~/.config/systemd/user/
ln -sf "$(pwd)/systemd/display-off.timer" ~/.config/systemd/user/
ln -sf "$(pwd)/systemd/display-on.service" ~/.config/systemd/user/
ln -sf "$(pwd)/systemd/display-on.timer" ~/.config/systemd/user/

systemctl --user daemon-reload
systemctl --user enable --now display-off.timer
systemctl --user enable --now display-on.timer

