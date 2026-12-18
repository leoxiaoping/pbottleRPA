@echo off
chcp 65001 >nul
cd .

echo 正在检测 Node.js / npm 环境...
where npm.cmd >nul 2>nul
if errorlevel 1 goto :install_node

:npm_ready
echo 正在卸载模块中
call npm.cmd uninstall  exceljs xlsx mammoth docx
echo.

echo.
echo 卸载完成!~    按任意键退出

pause
exit /b 0

:install_node
echo 未检测到 Node.js / npm，正在打开安装说明页面...
start "" "https://rpa.pbottle.com/a-13943.html"
echo 请按页面提示安装 Node.js，然后重新运行本脚本。
pause
exit /b 0
