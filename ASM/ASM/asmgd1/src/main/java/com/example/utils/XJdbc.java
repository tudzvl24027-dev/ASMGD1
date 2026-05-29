package com.example.utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class XJdbc {
    // Giữ nguyên chuỗi kết nối và tài khoản sa/123456 chuẩn máy của mày
    // Chỉ đổi databaseName thành OE_Entertainment để khớp với bài Assignment
    private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=OE_Entertainment;encrypt=false;trustServerCertificate=true";
    private static final String USERNAME = "sa";
    private static final String PASSWORD = "123456";

    private static Connection connection = null;

    public static Connection getConnection() {
        try {
            // Nạp driver SQL Server chuẩn
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            
            // Singleton Pattern: Nếu chưa có kết nối hoặc kết nối bị đóng thì mới tạo mới
            if (connection == null || connection.isClosed()) {
                connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
                System.out.println("Connected to SQL Server database successfully!");
            }
        } catch (Exception e) {
            System.err.println("Database connection failed!");
            e.printStackTrace();
        }
        return connection;
    }
}
