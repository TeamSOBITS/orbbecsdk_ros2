#!/bin/bash
# Installs the Orbbec udev rules; ROS and system dependencies come from rosdep (package.xml).
set -e
echo "╔══╣ Install: OrbbecSDK ROS2 (STARTING) ╠══╗"
# Containers run no udev daemon; the rules need one to apply.
pgrep -x systemd-udevd >/dev/null || sudo /lib/systemd/systemd-udevd --daemon
sudo bash "$(dirname "$0")/orbbec_camera/scripts/install_udev_rules.sh"
echo "╚══╣ Install: OrbbecSDK ROS2 (FINISHED) ╠══╝"
