package com.donmario.connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase para gestionar la conexión a la base de datos MySQL
 * Utiliza el patrón Singleton para manejar conexiones
 */
public class ConnectionMySql {

	// Configuración de la base de datos
	private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
	private static final String DB_URL = "jdbc:mysql://localhost:3306/donmario";
	private static final String DB_USER = "root";
	private static final String DB_PASSWORD = "123456"; // CAMBIAR EN PRODUCCIÓN

	// Parámetros adicionales para mejorar la conexión
	private static final String DB_PARAMS = "?useSSL=false&serverTimezone=America/Lima&allowPublicKeyRetrieval=true";

	/**
	 * Obtiene una conexión a la base de datos
	 * 
	 * @return Connection objeto de conexión a MySQL
	 */
	public static Connection getConnection() {
		Connection connection = null;
		try {
			// Cargar el driver de MySQL
			Class.forName(DB_DRIVER);

			// Establecer la conexión
			connection = DriverManager.getConnection(DB_URL + DB_PARAMS, DB_USER, DB_PASSWORD);

			// Configurar la conexión
			if (connection != null) {
				connection.setAutoCommit(true);
				System.out.println("[INFO] Conexión a base de datos establecida exitosamente");
			}

		} catch (ClassNotFoundException e) {
			System.err.println("[ERROR] Driver MySQL no encontrado: " + e.getMessage());
			e.printStackTrace();
		} catch (SQLException e) {
			System.err.println("[ERROR] Error al conectar a la base de datos: " + e.getMessage());
			e.printStackTrace();
		} catch (Exception e) {
			System.err.println("[ERROR] Error inesperado en ConnectionMySql.getConnection(): " + e.getMessage());
			e.printStackTrace();
		}

		return connection;
	}

	/**
	 * Cierra una conexión de manera segura
	 * 
	 * @param connection la conexión a cerrar
	 */
	public static void closeConnection(Connection connection) {
		if (connection != null) {
			try {
				if (!connection.isClosed()) {
					connection.close();
					System.out.println("[INFO] Conexión cerrada exitosamente");
				}
			} catch (SQLException e) {
				System.err.println("[ERROR] Error al cerrar la conexión: " + e.getMessage());
				e.printStackTrace();
			}
		}
	}

	/**
	 * Verifica si la conexión es válida
	 * 
	 * @param connection la conexión a verificar
	 * @return true si la conexión es válida, false en caso contrario
	 */
	public static boolean isValidConnection(Connection connection) {
		try {
			return connection != null && !connection.isClosed() && connection.isValid(2);
		} catch (SQLException e) {
			System.err.println("[ERROR] Error al verificar la conexión: " + e.getMessage());
			return false;
		}
	}
}
