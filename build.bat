@echo off
REM Build + sign the app on Windows. Requires Java 11+ (curl ships with Windows 10+).
setlocal
cd /d "%~dp0"
set APKTOOL_VER=2.10.0
set SIGNER_VER=1.3.0
if not exist .tools mkdir .tools
if not exist build mkdir build
if not exist dist mkdir dist

if not exist .tools\apktool.jar curl -fL -o .tools\apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v%APKTOOL_VER%/apktool_%APKTOOL_VER%.jar
if not exist .tools\uber-apk-signer.jar curl -fL -o .tools\uber-apk-signer.jar https://github.com/patrickfav/uber-apk-signer/releases/download/v%SIGNER_VER%/uber-apk-signer-%SIGNER_VER%.jar

echo ==^> Building
if exist build\out rmdir /s /q build\out
java -jar .tools\apktool.jar b app -o build\unsigned.apk || exit /b 1

echo ==^> Signing + zipalign
if exist keystore\release.jks (
  if "%KS_PASS%"=="" ( echo Set KS_PASS first & exit /b 1 )
  if "%KS_ALIAS%"=="" set KS_ALIAS=release
  java -jar .tools\uber-apk-signer.jar -a build\unsigned.apk --out build\out --ks keystore\release.jks --ksAlias %KS_ALIAS% --ksPass %KS_PASS% --ksKeyPass %KS_PASS% || exit /b 1
) else (
  echo    (no keystore\release.jks found - using the debug key)
  java -jar .tools\uber-apk-signer.jar -a build\unsigned.apk --out build\out || exit /b 1
)
for /f "delims=" %%f in ('dir /b /o-d build\out\*.apk') do ( copy /y "build\out\%%f" dist\murafiq-glass.apk >nul & goto done )
:done
echo ==^> Done: dist\murafiq-glass.apk
