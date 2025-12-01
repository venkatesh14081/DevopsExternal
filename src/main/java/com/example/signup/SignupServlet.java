package com.example.signup;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // --------- JAVA (Server-Side) Validation ---------

        if (name == null || name.trim().isEmpty()) {
            out.println("<h3>Server Validation: Name is required</h3>");
            out.println("<a href='signup.jsp'>Go back</a>");
            return;
        }

        if (email == null || email.trim().isEmpty()
                || !email.contains("@") || !email.contains(".")) {
            out.println("<h3>Server Validation: Invalid email</h3>");
            out.println("<a href='signup.jsp'>Go back</a>");
            return;
        }

        if (password == null || password.length() < 6) {
            out.println("<h3>Server Validation: Password must be at least 6 characters</h3>");
            out.println("<a href='signup.jsp'>Go back</a>");
            return;
        }

        if (!password.equals(confirmPassword)) {
            out.println("<h3>Server Validation: Passwords do not match</h3>");
            out.println("<a href='signup.jsp'>Go back</a>");
            return;
        }

        // If all validation passes
        out.println("<h2>Signup Successful!</h2>");
        out.println("<p>Welcome, " + name + " (" + email + ")</p>");
     // After validation success
        try {
            Connection con = DBConnection.getConnection();
            String query = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int row = ps.executeUpdate();

            if (row > 0) {
                out.println("<h2>Signup Successful!</h2>");
                out.println("<a href='login.jsp'>Click here to Login</a>");
            } else {
                out.println("<h3>Signup failed. Try again!</h3>");
                out.println("<a href='signup.jsp'>Back</a>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}