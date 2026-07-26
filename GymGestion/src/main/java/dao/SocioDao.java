package dao;

import modelo.Socio;
import util.ConexionDB;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class SocioDao {

    public boolean existeDocumento(String documento){

        // Aquí irá la consulta SQL
        String sql =
                "SELECT COUNT(*) FROM Socio WHERE documento = ?";


        try(
                Connection con = ConexionDB.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ){

            ps.setString(1, documento);


            ResultSet rs = ps.executeQuery();


            if(rs.next()){

                int cantidad = rs.getInt(1);

                return cantidad > 0;

            }


        }catch(SQLException e){

            System.out.println(
                    "Error en consulta: " + e.getMessage()
            );

        }


        return false;
    }

    public boolean guardar(Socio oSocio){


        String sql =
                "INSERT INTO Socio " +
                        "(Documento,Nombre,Apellidos,Telefono, Correo, FechaNacimiento, Activo) " +
                        "VALUES (?, ?, ?, ?, ?, ?, 'Activo')";


        try(
                Connection con = ConexionDB.conectar();
                PreparedStatement ps = con.prepareStatement(sql)
        ){


            ps.setString(1, oSocio.getDocumento());

            ps.setString(2, oSocio.getNombre());

            ps.setString(3, oSocio.getApellido());
            ps.setString(4, oSocio.getTelefono());
            ps.setString(5, oSocio.getCorreo());
            ps.setDate(6, java.sql.Date.valueOf(oSocio.getFechaNacimiento()));


            ps.executeUpdate();


            return true;


        }catch(SQLException e){


            System.out.println(
                    "Error insertando usuario: "
                            + e.getMessage()
            );


            return false;

        }

    }
}
