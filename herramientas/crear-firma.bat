@echo off
rem Crea la firma definitiva de Smart Box Retro en este PC. Ejecutar UNA sola vez.
rem No subas a GitHub ni compartas en un chat los archivos que genera.
setlocal
set "KT=keytool"
if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\keytool.exe" set "KT=%ProgramFiles%\Android\Android Studio\jbr\bin\keytool.exe"
set "DEST=%USERPROFILE%\Documents\Firma Smart Box Retro"
if exist "%DEST%\smart-box-retro.jks" (
  echo Ya existe una firma en "%DEST%". No se cambio nada.
  pause
  exit /b 1
)
mkdir "%DEST%" 2>nul
echo Inventa una clave larga. Se pide dos veces y no se ve al escribir.
"%KT%" -genkeypair -keystore "%DEST%\smart-box-retro.jks" -storetype PKCS12 -alias retro -keyalg RSA -keysize 4096 -validity 12000 -dname "CN=Smart Box Retro, O=Smart Box Connect, C=CL"
if errorlevel 1 (
  echo No se pudo crear. Instala Android Studio o Java 17 e intenta otra vez.
  pause
  exit /b 1
)
powershell -NoProfile -Command "[IO.File]::WriteAllText($env:DEST + '\base64.txt', [Convert]::ToBase64String([IO.File]::ReadAllBytes($env:DEST + '\smart-box-retro.jks')))"
echo.
echo Listo. Carga estos secretos en GitHub:
echo   SBC_KEYSTORE_BASE64 = todo el contenido de base64.txt
echo   SBC_KEYSTORE_PASS   = tu clave
echo   SBC_KEY_ALIAS       = retro
echo   SBC_KEY_PASS        = la misma clave
echo Guarda una copia de la carpeta y de la clave fuera de este PC.
explorer "%DEST%"
pause
