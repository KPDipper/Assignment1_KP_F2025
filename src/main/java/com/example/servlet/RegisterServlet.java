package com.example.servlet;

import com.example.model.User;
import com.example.util.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get form data
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String country = request.getParameter("country");
        String zip = request.getParameter("zip");
        String email = request.getParameter("email");
        String sex = request.getParameter("sex");
        String language = request.getParameter("language");
        String about = request.getParameter("about");

        // Fill User object
        User user = new User();
        user.setUserId(userId);
        user.setPassword(password);
        user.setName(name);
        user.setAddress(address);
        user.setCountry(country);
        user.setZip(zip);
        user.setEmail(email);
        user.setSex(sex);
        user.setLanguage(language);
        user.setAbout(about);

        // Call DAO
        int status = UserDAO.registerUser(user);

        if (status > 0) {
            out.println("<h2>Registration Successful!</h2>");
        } else {
            out.println("<h2>Registration Failed. Try again.</h2>");
        }

        out.close();
    }
}
