@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================================
echo   Bike NYC Windows x64 分卷合并与校验工具
echo ========================================================
echo.
if not exist "BikeNYC-Portable-win-x64.exe.001" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.001
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.002" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.002
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.003" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.003
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.004" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.004
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.005" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.005
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.006" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.006
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.007" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.007
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.008" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.008
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
if not exist "BikeNYC-Portable-win-x64.exe.009" (
    echo [错误] 缺少分卷文件: BikeNYC-Portable-win-x64.exe.009
    echo 请确认所有 9 个分卷 (.001 ~ .009) 都已下载到当前同一文件夹中！
    pause
    exit /b 1
)
echo 正在无损合并所有分卷，请稍候...
copy /b "BikeNYC-Portable-win-x64.exe.001" + "BikeNYC-Portable-win-x64.exe.002" + "BikeNYC-Portable-win-x64.exe.003" + "BikeNYC-Portable-win-x64.exe.004" + "BikeNYC-Portable-win-x64.exe.005" + "BikeNYC-Portable-win-x64.exe.006" + "BikeNYC-Portable-win-x64.exe.007" + "BikeNYC-Portable-win-x64.exe.008" + "BikeNYC-Portable-win-x64.exe.009" "BikeNYC-Portable-win-x64.exe" >nul
if errorlevel 1 (
    echo [错误] 合并失败，请检查磁盘剩余空间。
    pause
    exit /b 1
)
echo.
echo [完成] 已成功生成: BikeNYC-Portable-win-x64.exe
echo 期望 SHA256: 3700771c21a24ff8edd43e3df46ca9fc92e8222bb6902fb8fb45051ded3a7feb
echo 实际 SHA256:
certutil -hashfile "BikeNYC-Portable-win-x64.exe" SHA256 | findstr /v "SHA256 CertUtil"
echo.
echo 现在可以直接双击运行 BikeNYC-Portable-win-x64.exe 了！
pause
