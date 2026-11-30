@echo off
chcp 65001 >nul
title Conferencia - inicio
rem Inicia la presentacion (puerto 4000) y CampusFest para la demo (puerto 5173).
rem SLIDES apunta a la carpeta slides de este repo.
rem TALLER apunta a tu copia local del template https://github.com/iDiegoIbarra/campusfest (ajustala).
set SLIDES=%~dp0..\slides
set TALLER=%USERPROFILE%\Repos\campusfest

if not exist "%SLIDES%\node_modules" (
  echo  Instalando dependencias de la presentacion...
  pushd "%SLIDES%" && call npm install >nul 2>&1 & popd
)
if not exist "%SLIDES%\dist\index.html" (
  echo  Compilando la presentacion...
  pushd "%SLIDES%" && call npm run build >nul 2>&1 & popd
)

netstat -ano | findstr /r /c:":4000 .*LISTENING" >nul
if errorlevel 1 start "PRESENTACION - no cerrar (puerto 4000)" /min cmd /k "cd /d %SLIDES% && node serve-dist.mjs"

if exist "%TALLER%\scripts\serve.mjs" (
  netstat -ano | findstr /r /c:":5173 .*LISTENING" >nul
  if errorlevel 1 start "CAMPUSFEST demo - no cerrar (puerto 5173)" /min cmd /k "cd /d %TALLER% && node scripts/serve.mjs"
) else (
  echo  Aviso: no encontre CampusFest en %TALLER%. Ajusta la variable TALLER en este archivo.
)

echo  Esperando a que arranque la presentacion...
set /a intentos=0
:esperar
curl -s -o nul http://localhost:4000 && goto listo
set /a intentos+=1
if %intentos% geq 30 goto fallo
timeout /t 1 >nul
goto esperar

:listo
if exist "%TALLER%\scripts\serve.mjs" start "" "http://localhost:5173/?hoy=2026-11-26"
timeout /t 1 >nul
start "" "http://localhost:4000/1"
echo.
echo  Presentacion:      http://localhost:4000   (F = pantalla completa)
echo  Modo presentador:  http://localhost:4000/presenter
echo.
goto fin

:fallo
echo  ERROR: la presentacion no respondio en 30 segundos. Revisa la ventana "PRESENTACION".

:fin
pause
