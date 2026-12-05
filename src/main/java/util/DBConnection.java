package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    // Local defaults (used when no environment variables are set).
    // On the cloud server, DB_URL / DB_USER / DB_PASS environment variables win.
    private static final String LOCAL_URL  = "jdbc:mysql://localhost:3306/portfolio?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Tokyo";
    private static final String LOCAL_USER = "root";
    private static final String LOCAL_PASS = "YOUR_PASSWORD"; // <-- put your real local password here on YOUR pc only

    public static Connection getConnection() throws Exception {
        String url  = System.getenv("DB_URL");
        String user = System.getenv("DB_USER");
        String pass = System.getenv("DB_PASS");
        if (url == null || url.isEmpty())   { url  = LOCAL_URL; }
        if (user == null || user.isEmpty()) { user = LOCAL_USER; }
        if (pass == null || pass.isEmpty()) { pass = LOCAL_PASS; }
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // new driver
        } catch (ClassNotFoundException e) {
            Class.forName("com.mysql.jdbc.Driver"); // old driver (school PC)
        }
        return DriverManager.getConnection(url, user, pass);
    }
}