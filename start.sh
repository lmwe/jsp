#!/bin/bash

echo "========================================"
echo "正在启动JSP下拉框联动示例..."
echo "========================================"
echo ""

cd "$(dirname "$0")"

echo "[1/2] 清理之前的构建..."
mvn clean

echo ""
echo "[2/2] 启动Tomcat服务器..."
echo "服务器启动后，请访问: http://localhost:8080/jsp/"
echo "按 Ctrl+C 停止服务器"
echo ""

mvn tomcat7:run
