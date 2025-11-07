package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.Vehicle;


@WebServlet("/EditVehicleServlet")
public class EditVehicleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String URL = "jdbc:mysql://localhost:3306/vi?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "Root";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("ManageVehicleServlet");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); 
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);

            int id = Integer.parseInt(idStr);
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM vehicleinvestigation WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setOwnerName(rs.getString("owner_name"));
                vehicle.setModelName(rs.getString("model_name"));
                vehicle.setColour(rs.getString("colour"));
                vehicle.setRegistrationNo(rs.getString("registration_no"));
                vehicle.setReason(rs.getString("reason"));
                vehicle.setStatus(rs.getString("status"));

                request.setAttribute("vehicle", vehicle); 
                request.getRequestDispatcher("edit.jsp").forward(request, response);
            } else {
                response.sendRedirect("ManageVehicleServlet");
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error occurred: " + e.getMessage() + "</h3>");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
