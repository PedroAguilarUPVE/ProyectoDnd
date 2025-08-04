package controladores;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.swing.JOptionPane;

import conexion.ConexionBDSQLServer;
import modelos.OLogin;

public class CLogin {
	private static Connection conexion = null;
	private static String sql;

	public static OLogin IniciarSesion(String usuario, String password) {
		// TODO Auto-generated method stub
		OLogin login = new OLogin();
		sql = "EXEC IniciarSesion ?,?";
		try (Connection conexion = ConexionBDSQLServer.GetConexion();
			PreparedStatement sentencia = conexion.prepareStatement(sql)) {
				sentencia.setString(1, usuario);
				sentencia.setString(2, password);
				ResultSet rs = sentencia.executeQuery();
				System.out.println("Prueba login");
				while (rs.next()) {
					login.setId_login(rs.getInt("id_login"));
					System.out.println("id_login: "+login.getId_login());
					login.setAcceso(rs.getString("acceso"));
					System.out.println("acceso: "+login.getAcceso());

				}
				rs.close();
				login.setUsuario(usuario);
				login.setPassword(password);
				
				return login;

		}
		catch (SQLException e) {
			System.err.println(e.getMessage());
			//JOptionPane.showMessageDialog(null, "Error al iniciar sesion", "Error", JOptionPane.ERROR_MESSAGE);
			login.setId_login(-1);
			return login;
		}
		
	}

}
