#!/bin/bash

# patch 管理脚本
# 使用方法：
#   ./patch_script.sh generate <project_name>  # 生成 patch
#   ./patch_script.sh apply <project_name>    # 应用 patch

PROJECT_ROOT_PATH="$(pwd)"
KERNEL_DIR="/home/wt/Learn/taishanpi/Linux/SDK/kernel"
ACTION="$1"
PROJECT_NAME="$2"
PATCH_FILE="$PROJECT_ROOT_PATH/${PROJECT_NAME}/${PROJECT_NAME}.patch"

if [ -z "$ACTION" ] || [ -z "$PROJECT_NAME" ]; then
    echo "Usage: $0 {generate|apply} <project_name>"
    exit 1
fi

echo "Project root path: $PROJECT_ROOT_PATH"
echo "Kernel directory: $KERNEL_DIR"
echo "Action: $ACTION"
echo "Patch file: $PATCH_FILE"

case "$ACTION" in
    generate|gen)
        echo "Generating patch from: $KERNEL_DIR"
        echo "Patch file: $PATCH_FILE"
        cd "$KERNEL_DIR" || { echo "Kernel directory not found: $KERNEL_DIR"; exit 1; }
        if git diff --quiet; then
            echo "No changes to commit."
            exit 0
        fi
        git diff > "$PATCH_FILE"
        echo "Patch generated successfully: $PATCH_FILE"
        ;;
    apply)
        echo "Applying patch from: $PATCH_FILE"
        echo "Kernel directory: $KERNEL_DIR"
        if [ ! -f "$PATCH_FILE" ]; then
            echo "Patch file not found: $PATCH_FILE"
            exit 1
        fi
        cd "$KERNEL_DIR" || { echo "Kernel directory not found: $KERNEL_DIR"; exit 1; }
        if git apply "$PATCH_FILE"; then
            echo "Patch applied successfully."
        else
            echo "Failed to apply patch."
            exit 1
        fi
        ;;
    *)
        echo "Usage: $0 {generate|apply} <patch_path>"
        exit 1
        ;;
esac