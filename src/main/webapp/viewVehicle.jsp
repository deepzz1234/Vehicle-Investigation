<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.Vehicle" %>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    List<Vehicle> vehicleList = (List<Vehicle>) request.getAttribute("vehicleList");
    if(vehicleList == null) {
        vehicleList = new ArrayList<>();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            java.sql.Connection conn = java.sql.DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/vi?useSSL=false&serverTimezone=UTC", "root", "Root");
            java.sql.Statement stmt = conn.createStatement();
            java.sql.ResultSet rs = stmt.executeQuery("SELECT * FROM vehicleinvestigation ORDER BY id DESC");
            while(rs.next()) {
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
            conn.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View & Manage Vehicle Investigations</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: url('https://images.unsplash.com/photo-1517672651691-24622a91b550?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y2FyJTIwYW5kJTIwYmlrZXxlbnwwfHwwfHx8MA%3D%3D&fm=jpg&q=60&w=3000') no-repeat center center/cover;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h2 {
            color: #fff;
            text-shadow: 0 0 10px #00e5ff;
            margin: 30px 0 10px;
            text-align: center;
        }

        .table-container {
            background: rgba(0,0,0,0.35);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 20px;
            width: 95%;
            max-width: 1200px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.5);
            animation: fadeIn 1s ease forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: #fff;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        th {
            background: linear-gradient(90deg, #00b4d8, #0077b6);
            color: #fff;
        }

        tr:hover {
            background: rgba(0, 229, 255, 0.15);
            transition: 0.3s;
        }

        select {
            padding: 6px;
            border-radius: 6px;
            border: none;
            background: rgba(255,255,255,0.15);
            color: #fff;
        }

        select option {
            background: rgba(0,0,0,0.5);
            color: #fff;
        }

        .actions button, .actions a {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 8px;
            color: #fff;
            border: none;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
            margin-right: 5px;
        }

        .edit-btn {
            background: linear-gradient(45deg, #28a745, #2ecc71);
        }

        .edit-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.5);
        }

        .delete-btn {
            background: linear-gradient(45deg, #dc3545, #e74c3c);
        }

        .delete-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(220, 53, 69, 0.5);
        }

        .back-link {
            display: block;
            width: 220px;
            text-align: center;
            margin: 20px auto;
            background: linear-gradient(45deg, #00b4d8, #0077b6);
            color: white;
            text-decoration: none;
            padding: 12px;
            border-radius: 12px;
            font-weight: bold;
            transition: 0.3s;
            text-shadow: 0 0 5px rgba(0,0,0,0.3);
        }

        .back-link:hover {
            transform: scale(1.05);
            background: linear-gradient(45deg, #0077b6, #00b4d8);
        }

        @media(max-width: 768px){
            .table-container { padding: 10px; }
            th, td { font-size: 14px; }
            .back-link { width: 80%; }
        }
    </style>
</head>
<body>

<h2>Vehicle Investigation Records</h2>

<div class="table-container">
<table>
    <tr>
        <th>ID</th>
        <th>Owner Name</th>
        <th>Model Name</th>
        <th>Colour</th>
        <th>Registration No</th>
        <th>Reason</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>

<%
    if (!vehicleList.isEmpty()) {
        for (Vehicle v : vehicleList) {
%>
    <tr>
        <td><%= v.getId() %></td>
        <td><%= v.getOwnerName() %></td>
        <td><%= v.getModelName() %></td>
        <td><%= v.getColour() %></td>
        <td><%= v.getRegistrationNo() %></td>
        <td><%= v.getReason() %></td>
        <td>
            <form action="ManageVehicleServlet" method="post">
                <input type="hidden" name="action" value="updateStatus">
                <input type="hidden" name="id" value="<%= v.getId() %>">
                <select name="status" onchange="this.form.submit()">
                    <option value="Pending" <%= "Pending".equals(v.getStatus()) ? "selected" : "" %>>Pending</option>
                    <option value="Under Investigation" <%= "Under Investigation".equals(v.getStatus()) ? "selected" : "" %>>Under Investigation</option>
                    <option value="Closed" <%= "Closed".equals(v.getStatus()) ? "selected" : "" %>>Closed</option>
                </select>
            </form>
        </td>
        <td class="actions">
            <a href="EditVehicleServlet?id=<%= v.getId() %>" class="edit-btn">Edit</a>
            <form action="ManageVehicleServlet" method="post" style="display:inline;">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" value="<%= v.getId() %>">
                <button type="submit" class="delete-btn" onclick="return confirm('Are you sure you want to delete this record?');">Delete</button>
            </form>
        </td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="8" style="text-align:center;">No records found</td>
    </tr>
<%
    }
%>
</table>
</div>

<a href="admin.jsp" class="back-link">Back to Dashboard</a>

</body>
</html>


