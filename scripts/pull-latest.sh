#!/bin/bash
set -e

echo "=== AI Factory: 更新 Submodules ==="

git submodule update --recursive --remote

echo "✅ 更新完成"
