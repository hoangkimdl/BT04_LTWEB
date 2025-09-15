package vn.iostar.test;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class TestLogin {
    public static void main(String[] args) {
        String username = "admin";    // Thử username
        String password = "301123";   // Thử password

        // Thông tin kết nối SQL Server
        String url = "jdbc:sqlserver://localhost:1433;databaseName=LTWEB";
        String user = "sa";           // đổi thành SQL Server username của bạn
        String pass = "1";       // đổi thành password SQL Server của bạn

        try {
            // Load driver
        	Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            // Kết nối
            Connection conn = DriverManager.getConnection(url, user, pass);

            // Chuẩn bị câu lệnh SQL
            String sql = "SELECT * FROM userBT04 WHERE username=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                System.out.println("Login thành công!");
                System.out.println("Fullname: " + rs.getString("fullname"));
                System.out.println("Phone: " + rs.getString("phone"));
            } else {
                System.out.println("Login thất bại! Sai username hoặc password.");
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
