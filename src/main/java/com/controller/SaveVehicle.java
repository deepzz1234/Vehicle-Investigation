package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/vehicle")
public class SaveVehicle extends HttpServlet {
    private static final long serialVersionUID = 1L;

   
    private static final String URL = "jdbc:mysql://localhost:3306/vi";
    private static final String USER = "root";
    private static final String PASSWORD = "Root"; // check your actual MySQL password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

       
        String owner = request.getParameter("owner_name");
        String model = request.getParameter("model_name");
        String colour = request.getParameter("colour");
        String registration = request.getParameter("registration");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
      
            Class.forName("com.mysql.cj.jdbc.Driver");

            
            conn = DriverManager.getConnection(URL, USER, PASSWORD);

            
            String sql = "INSERT INTO vehicleinvestigation (owner_name, model_name, colour, registration) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, owner);
            ps.setString(2, model);
            ps.setString(3, colour);
            ps.setString(4, registration);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                out.println("<h3> Vehicle details saved successfully into 'vehicleinvestigation'!</h3>");
            } else {
                out.println("<h3>❌ Failed to save vehicle details.</h3>");
            }

        } catch (Exception e) {
            e.printStackTrace(out);
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}