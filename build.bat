@echo off
REM Script para configurar y ejecutar el proyecto Don Mario

echo ========================================
echo    Don Mario - Script de Configuracion
echo ========================================
echo.

REM Verificar si Maven está instalado
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Maven no esta instalado o no esta en el PATH
    echo.
    echo Por favor, instala Maven desde: https://maven.apache.org/download.cgi
    echo O agrega Maven al PATH del sistema
    echo.
    pause
    exit /b 1
)

REM Verificar version de Java
echo Verificando Java...
java -version 2>&1 | findstr /i "version" > nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Java no esta instalado
    echo Por favor, instala Java 21 desde: https://adoptium.net/
    pause
    exit /b 1
)

echo [OK] Java encontrado
echo.

REM Verificar version de Maven
echo Verificando Maven...
mvn --version | findstr /i "Maven" > nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Maven encontrado
    echo.
)

REM Menu de opciones
:menu
echo.
echo Selecciona una opcion:
echo 1. Limpiar y compilar el proyecto
echo 2. Ejecutar tests
echo 3. Generar archivo WAR
echo 4. Limpiar, compilar y generar WAR
echo 5. Ver dependencias
echo 6. Ejecutar con Tomcat Maven Plugin
echo 7. Limpiar carpeta target
echo 8. Salir
echo.
set /p option="Ingresa tu opcion (1-8): "

if "%option%"=="1" goto clean_compile
if "%option%"=="2" goto test
if "%option%"=="3" goto package
if "%option%"=="4" goto clean_install
if "%option%"=="5" goto dependencies
if "%option%"=="6" goto tomcat_run
if "%option%"=="7" goto clean
if "%option%"=="8" goto end

echo [ERROR] Opcion invalida
goto menu

:clean_compile
echo.
echo Limpiando y compilando...
call mvn clean compile
pause
goto menu

:test
echo.
echo Ejecutando tests...
call mvn test
pause
goto menu

:package
echo.
echo Generando archivo WAR...
call mvn package
if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Archivo WAR generado en: target\donmario.war
)
pause
goto menu

:clean_install
echo.
echo Limpiando, compilando y generando WAR...
call mvn clean install
if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Proyecto compilado exitosamente
    echo [OK] Archivo WAR generado en: target\donmario.war
    echo.
    echo Para desplegar en Tomcat:
    echo 1. Copia target\donmario.war a la carpeta webapps de Tomcat
    echo 2. Inicia Tomcat
    echo 3. Accede a http://localhost:8080/donmario
)
pause
goto menu

:dependencies
echo.
echo Mostrando arbol de dependencias...
call mvn dependency:tree
pause
goto menu

:tomcat_run
echo.
echo Iniciando aplicacion con Tomcat Maven Plugin...
echo La aplicacion estara disponible en: http://localhost:8080/donmario
echo Presiona Ctrl+C para detener el servidor
echo.
call mvn tomcat7:run
pause
goto menu

:clean
echo.
echo Limpiando carpeta target...
call mvn clean
pause
goto menu

:end
echo.
echo Saliendo...
exit /b 0
