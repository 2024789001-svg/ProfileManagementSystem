package com.profile.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection conn = null;

        try {

            Class.forName("org.apache.derby.jdbc.ClientDriver");

            conn = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/StudentDB",
                    "app",
                    "app"
            );

        } catch (Exception e) {
    System.out.println("CONNECTION ERROR:");
    e.printStackTrace();
    throw new RuntimeException(e);
}

        return conn;
    }
}
