package com.java.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.java.model.SigupModel;

public class UserDAO {

    private Connection getConnection() throws Exception {
        String url = "jdbc:mysql://localhost:3306/airline";
        String user = "root";
        String password = "root";
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, user, password);
    }

    public String createUser(SigupModel user) {
        String result = "fail";

        try (Connection con = getConnection()) {
            String sql = "INSERT INTO users (fname, email, password, mobile, gender) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, user.getFname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getMobile());
            ps.setString(5, user.getGender());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                result = "success";
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public String loginCheck(String email, String password) {
        String status = "fail";

        try (Connection con = getConnection()) {
            String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
            	 status = rs.getString("fname");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
