package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionDB {
    private static final String URL = "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;database=dbGimnacio;user=sa;password=1234;encrypt=false;trustServerCertificate=true;";


    public static Connection conectar(){

        try {

            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            return DriverManager.getConnection(URL);

        } catch(ClassNotFoundException | SQLException e){

            throw new RuntimeException(
                    "Error conectando a SQL Server",
                    e
            );

        }
    }
}
