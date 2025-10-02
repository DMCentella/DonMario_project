# DonMario Project

Sistema de gestión web para Don Mario desarrollado con Jakarta EE y MySQL.

## 🚀 Tecnologías

- **Java**: 21 (LTS)
- **Jakarta EE**: 10
- **Tomcat**: 10.1.x
- **MySQL**: 8.x
- **Maven**: 3.9+
- **JSTL**: 3.0

## 📋 Requisitos Previos

1. **JDK 21** - [Descargar OpenJDK 21](https://adoptium.net/)
2. **Apache Tomcat 10.1.x** - [Descargar Tomcat](https://tomcat.apache.org/download-10.cgi)
3. **Maven 3.9+** - [Descargar Maven](https://maven.apache.org/download.cgi)
4. **MySQL 8.x** - [Descargar MySQL](https://dev.mysql.com/downloads/)

## 🔧 Configuración del Proyecto

### 1. Configurar Base de Datos

```sql
-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS donmario;

-- Ejecutar el script de base de datos
mysql -u root -p donmario < databasemysql.sql
```

### 2. Configurar Conexión a Base de Datos

Edita el archivo `src/main/java/com/donmario/connection/ConnectionMySql.java` y actualiza las credenciales:

```java
String url = "jdbc:mysql://localhost:3306/donmario";
String user = "tu_usuario";
String password = "tu_contraseña";
```

### 3. Compilar el Proyecto

```bash
mvn clean install
```

### 4. Desplegar en Tomcat

#### Opción A: Despliegue Manual
1. Copia el archivo `target/donmario.war` a la carpeta `webapps` de Tomcat
2. Inicia Tomcat desde `bin/startup.bat` (Windows) o `bin/startup.sh` (Linux/Mac)
3. Accede a: `http://localhost:8080/donmario`

#### Opción B: Usar Maven Plugin
```bash
mvn tomcat7:run
```
Accede a: `http://localhost:8080/donmario`

## 📁 Estructura del Proyecto

```
DonMario_project/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── donmario/
│       │           ├── connection/     # Conexión a BD
│       │           ├── dao/            # Acceso a datos
│       │           ├── entitys/        # Entidades
│       │           ├── interfaces/     # Interfaces
│       │           ├── models/         # Modelos de negocio
│       │           └── servlets/       # Controladores
│       └── webapp/
│           ├── *.jsp               # Vistas JSP
│           └── WEB-INF/
│               ├── web.xml         # Configuración web
│               └── lib/            # Librerías
├── pom.xml                         # Configuración Maven
└── databasemysql.sql              # Script de BD
```

## 🎯 Funcionalidades

- **Gestión de Empleados**: CRUD completo
- **Gestión de Distritos**: CRUD completo
- **Gestión de Menús**: CRUD completo
- **Sistema de Login**: Autenticación de usuarios

## 🔐 Seguridad

**IMPORTANTE**: Antes de desplegar en producción:

1. No almacenes contraseñas de BD en el código
2. Usa variables de entorno o archivos de configuración externos
3. Implementa validación y sanitización de datos
4. Usa conexiones HTTPS
5. Implementa protección CSRF

## 🐛 Solución de Problemas

### Error: "Cannot resolve jakarta.servlet"
- Asegúrate de tener Java 21 instalado
- Ejecuta `mvn clean install` para descargar dependencias

### Error de conexión a MySQL
- Verifica que MySQL esté ejecutándose
- Comprueba las credenciales en `ConnectionMySql.java`
- Asegúrate de que la base de datos `donmario` exista

### Tomcat no inicia
- Verifica que el puerto 8080 no esté en uso
- Comprueba los logs en `tomcat/logs/catalina.out`

## 📝 Comandos Útiles

```bash
# Limpiar y compilar
mvn clean compile

# Ejecutar tests
mvn test

# Generar WAR
mvn package

# Limpiar instalación completa
mvn clean install

# Ver árbol de dependencias
mvn dependency:tree
```

## 👥 Desarrollo

Para contribuir al proyecto:

1. Clona el repositorio
2. Crea una rama para tu feature
3. Realiza tus cambios
4. Ejecuta los tests
5. Crea un Pull Request

## 📄 Licencia

Este proyecto es privado y confidencial.

---

**Última actualización**: Octubre 2025
