package com.dbconnection;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {

    private static Properties props = new Properties();

    static {
        try {
            InputStream in = DBConnection.class
                    .getClassLoader()
                    .getResourceAsStream("application.properties");

            if (in == null) {
                throw new RuntimeException(
                    "application.properties NOT FOUND in classpath"
                );
            }

            props.load(in);
            Class.forName(props.getProperty("db.driver"));

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                props.getProperty("db.url"),
                props.getProperty("db.username"),
                props.getProperty("db.password")
        );
    }
}

