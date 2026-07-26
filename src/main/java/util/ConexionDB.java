package util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class ConexionDB {
    private static String url;
    private static String user;
    private static String password;
    private static String driver;

    static {
        try (InputStream input = ConexionDB.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties prop = new Properties();
            if (input != null) {
                prop.load(input);
                driver = prop.getProperty("db.driver", "com.microsoft.sqlserver.jdbc.SQLServerDriver");
                url = prop.getProperty("db.url", "jdbc:sqlserver://localhost:1433;databaseName=fitcimm;user=sa;password=1234;encrypt=false;trustServerCertificate=false;");
                user = prop.getProperty("db.user", "sa");
                password = prop.getProperty("db.password", "1234");
            } else {
                // Fallback default SQL Server
                driver = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
                url = "jdbc:sqlserver://localhost:1433;databaseName=fitcimm;user=sa;password=1234;encrypt=false;trustServerCertificate=false;";
                user = "sa";
                password = "1234";
            }
            Class.forName(driver);
        } catch (Exception e) {
            System.err.println("Error al cargar configuración de base de datos db.properties: " + e.getMessage());
        }
    }

    public static Connection conectar() {
        try {
            if (driver != null) {
                Class.forName(driver);
            }
            return DriverManager.getConnection(url, user, password);
        } catch (ClassNotFoundException | SQLException e) {
            throw new RuntimeException("Error al conectar con la base de datos (" + url + "): " + e.getMessage(), e);
        }
    }
}
