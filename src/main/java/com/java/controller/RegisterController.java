package com.java.controller;

import java.io.IOException;

import com.java.DAO.UserDAO;
import com.java.model.SigupModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterController")
public class RegisterController extends HttpServlet {
    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String name = request.getParameter("fname");
        String email = request.getParameter("Email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("moblie");
        String gender = request.getParameter("Gender");


        SigupModel sm = new SigupModel();
        sm.setFname(name);
        sm.setEmail(email);
        sm.setPassword(password);
        sm.setMobile(mobile);
        sm.setGender(gender);

        System.out.println(sm);

        UserDAO us = new UserDAO();

        String status = us.createUser(sm);
        System.out.println(status);

        if (status.equals("success")) {
            RequestDispatcher rd = request.getRequestDispatcher("signin.jsp");
            rd.forward(request, response);
        } else {
            RequestDispatcher rd = request.getRequestDispatcher("signup.jsp");
//            rd.forward(request, response);
        }

    }
}
