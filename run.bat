@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    http://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@echo off
echo.
echo ========================================
echo   Iniciando Proyecto Don Mario
echo ========================================
echo.

@REM Intentar encontrar Maven en ubicaciones comunes
set MAVEN_CMD=mvn

@REM Verificar si mvn está en el PATH
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Maven encontrado en PATH
    goto run_maven
)

@REM Buscar en ubicaciones comunes
if exist "C:\Program Files\Apache\Maven\bin\mvn.cmd" (
    set MAVEN_CMD="C:\Program Files\Apache\Maven\bin\mvn.cmd"
    echo [OK] Maven encontrado en: C:\Program Files\Apache\Maven
    goto run_maven
)

if exist "C:\Program Files\Maven\bin\mvn.cmd" (
    set MAVEN_CMD="C:\Program Files\Maven\bin\mvn.cmd"
    echo [OK] Maven encontrado en: C:\Program Files\Maven
    goto run_maven
)

if exist "C:\apache-maven\bin\mvn.cmd" (
    set MAVEN_CMD="C:\apache-maven\bin\mvn.cmd"
    echo [OK] Maven encontrado en: C:\apache-maven
    goto run_maven
)

if exist "%USERPROFILE%\apache-maven\bin\mvn.cmd" (
    set MAVEN_CMD="%USERPROFILE%\apache-maven\bin\mvn.cmd"
    echo [OK] Maven encontrado en: %USERPROFILE%\apache-maven
    goto run_maven
)

@REM Si no se encuentra Maven
echo [ERROR] No se pudo encontrar Maven en las ubicaciones comunes
echo.
echo Por favor, indica la ruta donde instalaste Maven:
set /p MAVEN_HOME="Ruta de Maven (ejemplo: C:\apache-maven-3.9.9): "

if exist "%MAVEN_HOME%\bin\mvn.cmd" (
    set MAVEN_CMD="%MAVEN_HOME%\bin\mvn.cmd"
    echo [OK] Maven encontrado en: %MAVEN_HOME%
    goto run_maven
) else (
    echo [ERROR] No se encontro Maven en la ruta especificada
    echo.
    echo Asegurate de:
    echo 1. Haber descargado Maven de: https://maven.apache.org/download.cgi
    echo 2. Haber extraido el ZIP a una carpeta
    echo 3. Proporcionar la ruta correcta
    pause
    exit /b 1
)

:run_maven
echo.
echo Limpiando proyecto anterior...
call %MAVEN_CMD% clean

echo.
echo Descargando dependencias y compilando...
call %MAVEN_CMD% install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   Compilacion exitosa!
    echo ========================================
    echo.
    echo Iniciando servidor Tomcat...
    echo La aplicacion estara disponible en:
    echo.
    echo   http://localhost:8080/donmario
    echo.
    echo Presiona Ctrl+C para detener el servidor
    echo.
    call %MAVEN_CMD% tomcat7:run
) else (
    echo.
    echo [ERROR] Hubo un problema al compilar el proyecto
    echo.
    echo Posibles soluciones:
    echo 1. Verifica que MySQL este corriendo
    echo 2. Verifica las credenciales en ConnectionMySql.java
    echo 3. Asegurate de tener conexion a internet para descargar dependencias
    pause
)
