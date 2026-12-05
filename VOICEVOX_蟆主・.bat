@echo off
chcp 65001 >nul
title VOICEVOX 導入 (My DAW 用)
echo VOICEVOX が未導入の場合だけ、インストールします。
echo すでにインストール済みなら、VOICEVOX_起動.bat を実行するだけで使えます。
echo.
set "FOUND="
for %%R in ("%LOCALAPPDATA%\Programs\VOICEVOX" "%ProgramFiles%\VOICEVOX") do if exist "%%~R" set "FOUND=1"
if defined FOUND (
  echo VOICEVOX は導入済みのようです。
  call "%~dp0VOICEVOX_起動.bat"
  exit /b 0
)
where winget >nul 2>nul
if not errorlevel 1 (
  echo winget でインストールします...
  winget install --id HiroshibaKazuyuki.VOICEVOX -e --accept-package-agreements --accept-source-agreements
)
echo.
echo インストールできなかった場合は、公式サイトからインストーラー(RTX 3060 なら DirectML/GPU 版)を入れてください。
start "" "https://voicevox.hiroshiba.jp/"
echo インストール後に VOICEVOX_起動.bat を実行してください。
pause
