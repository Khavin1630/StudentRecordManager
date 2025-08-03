package in.khavinproject.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseUtil {
	private static final String URL = "jdbc:mysql://localhost:3306/student_manager";
	private static final String USER ="root";
	private static final String PASS = "Khavin1605#";
	
	public static Connection getConnection() throws SQLException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			return DriverManager.getConnection(URL, USER, PASS);
		}catch(ClassNotFoundException e) {
			throw new SQLException("MySQL JDBC Driver not found", e);
		}
	}		
}
