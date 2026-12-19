@echo off
cd /d "%~dp0"
title 小窝一键上传
echo ============================================
echo   雪糕和eeu的小窝 - 一键上传
echo ============================================
echo.

echo [1/4] 暂存所有改动...
git add -A

echo [2/4] 提交（带时间戳）...
git diff --cached --quiet
if errorlevel 1 (
  git commit -m "更新小窝 %date% %time%"
  if errorlevel 1 (
    echo [错误] 提交失败，已中止。
    pause
    exit /b 1
  )
) else (
  echo   没有新的改动，跳过提交。
)

echo.
echo [3/4] 同步远程（自动处理分叉）...
git pull --rebase origin main
if errorlevel 1 (
  echo   出现问题，重试一次...
  git pull --rebase origin main
  if errorlevel 1 (
    echo [错误] 自动合并失败，请手动处理冲突后重试。
    pause
    exit /b 1
  )
)

echo.
echo [4/4] 推送到 GitHub...
git push origin main
if errorlevel 1 (
  echo   可能是代理抖动，重试一次...
  git push origin main
  if errorlevel 1 (
    echo [错误] 推送失败，请检查网络后重试。
    pause
    exit /b 1
  )
)

echo.
echo ============================================
echo   上传完成！GitHub 已是最新版。
echo   https://baozi-xia.github.io/xuegao-eeu-house/
echo ============================================
pause
