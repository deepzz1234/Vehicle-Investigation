package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLIntegrityConstraintViolationException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addvehicle")
public class AddVehicle extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String URL = "jdbc:mysql://localhost:3306/vi";
    private static final String USER = "root";
    private static final String PASSWORD = "Root";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String ownerName = request.getParameter("owner_name");
        String modelName = request.getParameter("model_name");
        String colour = request.getParameter("colour");
        String registrationNo = request.getParameter("registration_no");
        String reason = request.getParameter("reason");
        String status = request.getParameter("status");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASSWORD);

            String sql = "INSERT INTO vehicleinvestigation (owner_name, model_name, colour, registration_no, reason, status) VALUES (?, ?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, ownerName);
            ps.setString(2, modelName);
            ps.setString(3, colour);
            ps.setString(4, registrationNo);
            ps.setString(5, reason);
            ps.setString(6, status);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                
                out.println("<script type=\"text/javascript\">");
                out.println("alert(' Vehicle Registered Successfully');");
                out.println("window.location.href='registerVehicle.jsp';"); 
                out.println("</script>");
            }

        } catch (SQLIntegrityConstraintViolationException e) {
          
            out.println("<script type=\"text/javascript\">");
            out.println("alert(' Registration number already exists!');");
            out.println("window.location.href='registerVehicle.jsp';");
            out.println("</script>");
        } catch (Exception e) {
            e.printStackTrace(out);
            out.println("<script type=\"text/javascript\">");
            out.println("alert(' Error while adding vehicle. Please try again.');");
            out.println("window.location.href='registerVehicle.jsp';");
            out.println("</script>");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}
