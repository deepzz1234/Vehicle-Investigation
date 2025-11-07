package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.Vehicle;

/**
 * Servlet implementation class SearchVehicle
 */
@WebServlet("/SearchVehicleServlet")
public class SearchVehicleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String URL = "jdbc:mysql://localhost:3306/vi?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "Root";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String registrationNo = request.getParameter("registrationNo");
        String ownerName = request.getParameter("ownerName");

        List<Vehicle> vehicleList = new ArrayList<>();

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD)) {
                String sql = "SELECT * FROM vehicleinvestigation WHERE 1=1";
                
                if (registrationNo != null && !registrationNo.trim().isEmpty()) {
                    sql += " AND registration_no LIKE ?";
                }
                if (ownerName != null && !ownerName.trim().isEmpty()) {
                    sql += " AND owner_name LIKE ?";
                }

                PreparedStatement ps = conn.prepareStatement(sql);

                int index = 1;
                if (registrationNo != null && !registrationNo.trim().isEmpty()) {
                    ps.setString(index++, "%" + registrationNo.trim() + "%");
                }
                if (ownerName != null && !ownerName.trim().isEmpty()) {
                    ps.setString(index++, "%" + ownerName.trim() + "%");
                }

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Vehicle v = new Vehicle();
                    v.setId(rs.getInt("id"));
                    v.setOwnerName(rs.getString("owner_name"));
                    v.setModelName(rs.getString("model_name"));
                    v.setColour(rs.getString("colour"));
                    v.setRegistrationNo(rs.getString("registration_no"));
                    v.setReason(rs.getString("reason"));
                    v.setStatus(rs.getString("status"));
                    vehicleList.add(v);
                }

                rs.close();
                ps.close();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

       
        request.setAttribute("vehicleList", vehicleList);
        request.getRequestDispatcher("searchPublic.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}