@echo off
chcp 65001 > nul
cd /d "%~dp0"
echo Suzcel-Setup-1.6.0.exe を組み立てています...
for %%F in (Suzcel-Setup-1.6.0.exe.part01 Suzcel-Setup-1.6.0.exe.part02 Suzcel-Setup-1.6.0.exe.part03 Suzcel-Setup-1.6.0.exe.part04 Suzcel-Setup-1.6.0.exe.part05 Suzcel-Setup-1.6.0.exe.part06 Suzcel-Setup-1.6.0.exe.part07) do if not exist "%%F" (
  echo 部品 %%F が見つかりません。すべての部品をこのバッチと同じフォルダに置いてください。
  pause
  exit /b 1
)
copy /b Suzcel-Setup-1.6.0.exe.part01+Suzcel-Setup-1.6.0.exe.part02+Suzcel-Setup-1.6.0.exe.part03+Suzcel-Setup-1.6.0.exe.part04+Suzcel-Setup-1.6.0.exe.part05+Suzcel-Setup-1.6.0.exe.part06+Suzcel-Setup-1.6.0.exe.part07 "Suzcel-Setup-1.6.0.exe" > nul
if errorlevel 1 (
  echo 組み立てに失敗しました。
  pause
  exit /b 1
)
for /f "tokens=* delims=" %%H in ('certutil -hashfile "Suzcel-Setup-1.6.0.exe" SHA256 ^| findstr /v ":"') do (
  set "HASH=%%H"
  goto :check
)
:check
set "HASH=%HASH: =%"
if /i "%HASH%"=="E38B654E4DF6B22A5F9009A9FEE05BE31B23C9B6CB19C1C208EEF0F3A593E76A" (
  echo できました: Suzcel-Setup-1.6.0.exe（中身の確認も OK）
  echo 部品のファイル（.part01 など）は削除してかまいません。
) else (
  echo 組み立てたファイルの中身が元と違います。部品をもう一度受け取り直してください。
  del "Suzcel-Setup-1.6.0.exe"
  pause
  exit /b 1
)
pause
