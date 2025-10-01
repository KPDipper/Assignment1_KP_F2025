package com.example.util;

import java.sql.Connection;

public class DBTest {
    public static void main(String[] args) {
        try {
            Connection conn = DBUtil.getConnection();
            if (conn != null) {
                System.out.println("Connected to DB successfully!");
                conn.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
