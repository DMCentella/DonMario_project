# INSTRUCCIONES DE INSTALACIÓN Y CONFIGURACIÓN

## 📦 Paso 1: Instalar Prerequisitos

### 1.1 Instalar Java 21
1. Descarga Java 21 (LTS) de: https://adoptium.net/
2. Ejecuta el instalador
3. Verifica la instalación abriendo PowerShell y ejecutando:
   ```powershell
   java -version
   ```
   Deberías ver algo como: `openjdk version "21.0.x"`

### 1.2 Instalar Apache Maven
1. Descarga Maven desde: https://maven.apache.org/download.cgi
2. Extrae el archivo ZIP a `C:\Program Files\Apache\Maven`
3. Agrega Maven al PATH:
   - Abre "Variables de entorno" (busca en el menú inicio)
   - En "Variables del sistema", selecciona "Path" y haz clic en "Editar"
   - Agrega: `C:\Program Files\Apache\Maven\bin`
   - Clic en "Aceptar" en todas las ventanas
4. Abre una nueva ventana de PowerShell y verifica:
   ```powershell
   mvn --version
   ```

### 1.3 Instalar Apache Tomcat 10.1.x
1. Descarga Tomcat 10.1.x desde: https://tomcat.apache.org/download-10.cgi
2. Extrae el archivo ZIP a `C:\Program Files\Apache\Tomcat10`
3. (Opcional) Configura Tomcat como servicio de Windows

### 1.4 Instalar MySQL 8.x
1. Descarga MySQL desde: https://dev.mysql.com/downloads/installer/
2. Ejecuta el instalador y configura:
   - Usuario: root
   - Contraseña: (elige una contraseña segura)
   - Puerto: 3306

---

## 🔧 Paso 2: Configurar el Proyecto

### 2.1 Configurar Base de Datos
1. Abre MySQL Workbench o la línea de comandos de MySQL
2. Ejecuta:
   ```sql
   CREATE DATABASE IF NOT EXISTS donmario CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
3. Importa el script de base de datos:
   ```sql
   USE donmario;
   SOURCE C:/Users/tassa/DonMario_project/databasemysql.sql;
   ```

### 2.2 Actualizar Credenciales de Conexión
1. Abre el archivo:
   `src/main/java/com/donmario/connection/ConnectionMySql.java`
2. Actualiza las credenciales:
   ```java
   String user = "root";
   String password = "TU_CONTRASEÑA_MYSQL";
   ```

### 2.3 Descargar Dependencias Maven
1. Abre PowerShell en la carpeta del proyecto
2. Ejecuta:
   ```powershell
   cd C:\Users\tassa\DonMario_project
   mvn clean install
   ```
   Esto descargará todas las dependencias necesarias

---

## 🚀 Paso 3: Compilar y Ejecutar

### Opción A: Usar el Script de Compilación
1. Ejecuta el archivo `build.bat` haciendo doble clic
2. Selecciona la opción 4 para compilar el proyecto
3. Selecciona la opción 6 para ejecutar con Tomcat integrado

### Opción B: Línea de Comandos
```powershell
# Compilar el proyecto
mvn clean install

# Ejecutar con Tomcat Maven Plugin
mvn tomcat7:run
```

### Opción C: Desplegar en Tomcat Externo
1. Compila el proyecto:
   ```powershell
   mvn clean package
   ```
2. Copia `target/donmario.war` a `C:\Program Files\Apache\Tomcat10\webapps\`
3. Inicia Tomcat ejecutando:
   ```powershell
   C:\Program Files\Apache\Tomcat10\bin\startup.bat
   ```
4. Accede a: http://localhost:8080/donmario

---

## 🔍 Paso 4: Verificar la Instalación

### 4.1 Verificar Dependencias
```powershell
mvn dependency:tree
```

### 4.2 Verificar Compilación
```powershell
mvn clean compile
```
No deberías ver errores de compilación.

### 4.3 Acceder a la Aplicación
1. Abre un navegador
2. Visita: http://localhost:8080/donmario
3. Deberías ver la página de inicio de sesión

---

## ❗ Solución de Problemas Comunes

### Problema: "mvn no se reconoce como comando"
**Solución**: Maven no está en el PATH. Repite el paso 1.2 y asegúrate de cerrar y abrir una nueva ventana de PowerShell.

### Problema: "The import jakarta cannot be resolved"
**Solución**: Las dependencias no se han descargado. Ejecuta `mvn clean install`.

### Problema: "Cannot connect to database"
**Solución**: 
- Verifica que MySQL esté ejecutándose
- Verifica las credenciales en `ConnectionMySql.java`
- Verifica que la base de datos `donmario` exista

### Problema: "Port 8080 already in use"
**Solución**: 
- Cierra cualquier aplicación usando el puerto 8080
- O cambia el puerto en `pom.xml` (línea del plugin de Tomcat)

### Problema: "Java version mismatch"
**Solución**: 
- Verifica que tengas Java 21 instalado: `java -version`
- Si tienes múltiples versiones de Java, configura JAVA_HOME para apuntar a Java 21

---

## 📝 Comandos Útiles

```powershell
# Limpiar proyecto
mvn clean

# Compilar
mvn compile

# Ejecutar tests
mvn test

# Generar WAR
mvn package

# Limpiar e instalar
mvn clean install

# Ver árbol de dependencias
mvn dependency:tree

# Ejecutar con Tomcat
mvn tomcat7:run

# Actualizar dependencias
mvn clean install -U
```

---

## 📧 Soporte

Si encuentras algún problema, revisa:
1. Los logs de Tomcat: `logs/catalina.out`
2. Los logs de Maven: salida de la consola
3. Los logs de MySQL: revisa el servidor MySQL

---

**¡Listo!** Tu proyecto ahora está configurado para usar Java 21 y Tomcat 10.1.x con Jakarta EE 10.
