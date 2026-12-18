@echo off
chcp 65001 >nul
cd .

echo 正在检测 Node.js / npm 环境...
where npm.cmd >nul 2>nul
if errorlevel 1 goto :install_node

:npm_ready
echo 正在切换国内安装源 
call npm.cmd config set registry https://registry.npmmirror.com/
echo.

echo 正在安装模块中
call npm.cmd install  exceljs xlsx mammoth docx
echo.

echo.
echo 恭喜，安装完成!~    按任意键退出

pause
exit /b 0

:install_node
echo 未检测到 Node.js / npm，正在打开安装说明页面...
start "" "https://rpa.pbottle.com/a-13943.html?from=node_install"
echo 请按页面提示安装 Node.js，然后重新运行本脚本。
pause
exit /b 0
