#!/bin/bash

# image 管理脚本
# 使用方法：
#   ./copy_image.sh <image_name>     # 复制指定 image
#   ./copy_image.sh all             # 复制所有 image
#   ./copy_image.sh --help          # 显示帮助

IMAGE_DIR="/home/wt/Learn/taishanpi/Linux/SDK/rockdev"
OUTPUT_DIR="/home/wt/Samba/Learning/Build/taishanpai/Linux"

# 可选：输入名称映射到实际文件名
declare -A IMAGE_NAME_MAPPING=(
    ["kernel"]="boot.img"
    ["uboot"]="uboot.img"
    ["rootfs"]="rootfs.img"
    # 添加更多映射：["alias"]="actual_filename"
)

# 检查目录是否存在
if [ ! -d "$IMAGE_DIR" ]; then
    echo "Error: Source directory not found: $IMAGE_DIR"
    exit 1
fi

if [ ! -d "$OUTPUT_DIR" ]; then
    echo "Error: Output directory not found: $OUTPUT_DIR"
    mkdir -p "$OUTPUT_DIR" || { echo "Failed to create output directory: $OUTPUT_DIR"; exit 1; }
fi

IMAGE_NAME="$1"

if [ -z "$IMAGE_NAME" ] || [ "$IMAGE_NAME" == "--help" ]; then
    echo "Usage: $0 <image_name|all>"
    echo "  <image_name>  : Copy specific image file (supports aliases)"
    echo "  all           : Copy all images"
    echo "  --help        : Show this help"
    echo ""
    echo "Available aliases:"
    for alias in "${!IMAGE_NAME_MAPPING[@]}"; do
        echo "  $alias -> ${IMAGE_NAME_MAPPING[$alias]}"
    done
    exit 0
fi

# 映射输入名称到实际文件名
ACTUAL_IMAGE_NAME="${IMAGE_NAME_MAPPING[$IMAGE_NAME]:-$IMAGE_NAME}"

copy_image() {
    local src="$1"
    local dest="$OUTPUT_DIR/$(basename "$src")"

    echo "Copying: $src -> $dest"
    if cp -v "$src" "$dest"; then
        echo "Success: $dest"
    else
        echo "Failed: $src"
        return 1
    fi
}

if [ "$IMAGE_NAME" == "all" ]; then
    echo "Copying all images from $IMAGE_DIR to $OUTPUT_DIR"
    failed=0
    for file in "$IMAGE_DIR"/*; do
        if [ -f "$file" ]; then
            copy_image "$file" || ((failed++))
        fi
    done
    if [ $failed -eq 0 ]; then
        echo "All images copied successfully."
    else
        echo "Warning: $failed files failed to copy."
    fi
else
    IMAGE_PATH="$IMAGE_DIR/$ACTUAL_IMAGE_NAME"
    if [ ! -f "$IMAGE_PATH" ]; then
        echo "Error: Image not found: $IMAGE_PATH (mapped from '$IMAGE_NAME')"
        echo "Available images:"
        ls -1 "$IMAGE_DIR" 2>/dev/null || echo "No images found."
        echo ""
        echo "Available aliases:"
        for alias in "${!IMAGE_NAME_MAPPING[@]}"; do
            echo "  $alias -> ${IMAGE_NAME_MAPPING[$alias]}"
        done
        exit 1
    fi
    copy_image "$IMAGE_PATH"
fi