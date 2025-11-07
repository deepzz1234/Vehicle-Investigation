<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.Vehicle" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Check Vehicle Investigation Status</title>
<style>
/* --- Body & Background --- */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: url('https://images.wsj.net/im-560657/?width=700&height=467') no-repeat center center/cover;
    background-size: cover;
    overflow: hidden;
}

/* --- Floating Container --- */
.container {
    background: rgba(0,0,0,0.7);
    padding: 30px 25px;
    border-radius: 20px;
    width: 650px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.6);
    color: #fff;
    animation: fadeIn 1s ease forwards;
    transform: translateY(-20px);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.container:hover {
    transform: translateY(-25px);
    box-shadow: 0 20px 50px rgba(0,0,0,0.8);
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(50px); }
    to { opacity: 1; transform: translateY(0); }
}

/* --- Header --- */
h2 {
    text-align: center;
    margin-bottom: 25px;
    font-size: 28px;
    font-weight: 700;
    color: #00e5ff;
    text-shadow: 0 0 10px #00e5ff;
    animation: glow 2s infinite alternate;
}

@keyframes glow {
    from { text-shadow: 0 0 8px #00e5ff; }
    to { text-shadow: 0 0 20px #00e5ff; }
}

/* --- Form Styles --- */
label {
    display: block;
    margin-top: 10px;
    font-weight: bold;
    color: #fff;
}

input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border-radius: 8px;
    border: none;
    font-size: 14px;
    outline: none;
    background: rgba(255,255,255,0.9);
    color: #000;
    transition: 0.3s ease;
}

input[type="text"]::placeholder {
    color: #555;
}

input[type="text"]:focus {
    box-shadow: 0 0 10px #00e5ff;
    background: rgba(255,255,255,1);
}

/* --- Submit Button --- */
input[type="submit"] {
    margin-top: 15px;
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #00b4d8, #0077b6);
    color: white;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    transition: all 0.3s ease;
    box-shadow: 0 5px 15px rgba(0,0,0,0.5);
}

input[type="submit"]:hover {
    transform: translateY(-3px) scale(1.03);
    background: linear-gradient(135deg, #0077b6, #00b4d8);
    box-shadow: 0 10px 25px rgba(0,0,0,0.7);
}

/* --- Table Styles --- */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 25px;
    background: rgba(255,255,255,0.95);
    color: #000;
    border-radius: 10px;
    overflow: hidden;
}

th, td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: left;
}

th {
    background: linear-gradient(135deg, #00b4d8, #0077b6);
    color: #fff;
}

tr:hover { background-color: rgba(0, 180, 216, 0.1); }

/* --- No Records --- */
.no-records {
    text-align: center;
    color: #ff4d4d;
    margin-top: 20px;
    font-weight: bold;
}

/* --- Back Link --- */
.back-link {
    display: block;
    width: 180px;
    margin: 25px auto 0;
    text-align: center;
    background: linear-gradient(135deg, #0077b6, #00b4d8);
    color: white;
    padding: 10px;
    text-decoration: none;
    border-radius: 8px;
    transition: all 0.3s ease;
}

.back-link:hover {
    background: linear-gradient(135deg, #00b4d8, #0077b6);
    transform: translateY(-2px) scale(1.02);
}
</style>
</head>
<body>

<div class="container">
    <h2>Check Vehicle Investigation Status</h2>

    <!-- Search Form -->
    <form action="SearchVehicleServlet" method="get">
        <label>Registration Number:</label>
        <input type="text" name="registrationNo" placeholder="Enter registration number">

        <label>OR Owner Name:</label>
        <input type="text" name="ownerName" placeholder="Enter owner name">

        <input type="submit" value="Search">
    </form>

    <%
        List<Vehicle> vehicleList = (List<Vehicle>) request.getAttribute("vehicleList");
        if (vehicleList != null && !vehicleList.isEmpty()) {
    %>
        <table>
            <tr>
                <th>ID</th>
                <th>Owner Name</th>
                <th>Model Name</th>
                <th>Colour</th>
                <th>Registration No</th>
                <th>Reason</th>
                <th>Status</th>
            </tr>
            <%
                for (Vehicle v : vehicleList) {
            %>
            <tr>
                <td><%= v.getId() %></td>
                <td><%= v.getOwnerName() %></td>
                <td><%= v.getModelName() %></td>
                <td><%= v.getColour() %></td>
                <td><%= v.getRegistrationNo() %></td>
                <td><%= v.getReason() %></td>
                <td><%= v.getStatus() %></td>
            </tr>
            <%
                }
            %>
        </table>
    <%
        } else if (request.getAttribute("vehicleList") != null) {
    %>
        <div class="no-records">No records found</div>
    <%
        }
    %>

    <a href="home.jsp" class="back-link">Back to Home</a>
</div>

</body>
</html>
