#!/bin/bash
 
set -e

# Ros build
source "/opt/ros/humble/setup.bash"

# Ensure locally-installed solver libs (e.g. GTSAM from /usr/local) are visible
# to runtime linker for ROS2 nodes.
for d in /usr/local/lib /usr/local/lib64 /usr/local/lib/x86_64-linux-gnu; do
  if [ -d "$d" ] && [[ ":${LD_LIBRARY_PATH:-}:" != *":$d:"* ]]; then
    export LD_LIBRARY_PATH="$d${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  fi
done

# Refresh linker cache when running as root so libgtsam.so.* can be resolved.
if [ "$(id -u)" -eq 0 ] && command -v ldconfig >/dev/null 2>&1; then
  ldconfig >/dev/null 2>&1 || true
fi

echo "==============FAST-LIO ROS2 Docker Env Ready================"

cd /root/ros2_ws

exec "$@"
