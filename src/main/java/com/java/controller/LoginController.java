package com.java.controller;

import java.io.IOException;

import com.java.DAO.UserDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String email = req.getParameter("email");
        String ps = req.getParameter("password");

        UserDAO ls = new UserDAO();
        String fname = ls.loginCheck(email, ps);

        if (!fname.equals("failed")) {
            HttpSession session = req.getSession();
            session.setAttribute("userEmail", email);
            session.setAttribute("userfname", fname);
            resp.sendRedirect("dashboard.jsp");
        } else {
            RequestDispatcher rd = req.getRequestDispatcher("signin.jsp");
            rd.forward(req, resp);
        }
    }
}
