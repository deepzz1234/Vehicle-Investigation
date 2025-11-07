package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.Vehicle;

@WebServlet("/ManageVehicleServlet")
public class ManageVehicleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String URL = "jdbc:mysql://localhost:3306/vi?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "Root";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD)) {
            PreparedStatement ps = null;

          
            if (idStr != null && !idStr.isEmpty()) {
                int id = Integer.parseInt(idStr);

                switch(action) {
                    case "delete":
                        ps = conn.prepareStatement("DELETE FROM vehicleinvestigation WHERE id=?");
                        ps.setInt(1, id);
                        ps.executeUpdate();
                        break;

                    case "updateStatus":
                        String status = request.getParameter("status");
                        ps = conn.prepareStatement("UPDATE vehicleinvestigation SET status=? WHERE id=?");
                        ps.setString(1, status);
                        ps.setInt(2, id);
                        ps.executeUpdate();
                        break;

                    case "update":
                        String ownerName = request.getParameter("ownerName");
                        String modelName = request.getParameter("modelName");
                        String colour = request.getParameter("colour");
                        String registrationNo = request.getParameter("registrationNo");
                        String reason = request.getParameter("reason");
                        String fullStatus = request.getParameter("status");

                        ps = conn.prepareStatement(
                            "UPDATE vehicleinvestigation SET owner_name=?, model_name=?, colour=?, registration_no=?, reason=?, status=? WHERE id=?"
                        );
                        ps.setString(1, ownerName);
                        ps.setString(2, modelName);
                        ps.setString(3, colour);
                        ps.setString(4, registrationNo);
                        ps.setString(5, reason);
                        ps.setString(6, fullStatus);
                        ps.setInt(7, id);
                        ps.executeUpdate();
                        break;
                }

                if (ps != null) ps.close();
            }

         
            List<Vehicle> vehicleList = new ArrayList<>();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM vehicleinvestigation ORDER BY id DESC");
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
            stmt.close();

          
            request.setAttribute("vehicleList", vehicleList);
            request.getRequestDispatcher("viewVehicle.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error occurred: " + e.getMessage() + "</h3>");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
