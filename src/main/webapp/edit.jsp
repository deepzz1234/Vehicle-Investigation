<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Vehicle" %>
<%
    Vehicle vehicle = (Vehicle) request.getAttribute("vehicle");
    if (vehicle == null) {
        response.sendRedirect("ManageVehicleServlet");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Vehicle Record</title>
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
    overflow: hidden;
}

/* --- Floating Neon Card --- */
.form-container {
    background: rgba(0,0,0,0.55);
    padding: 40px 35px;
    border-radius: 25px;
    width: 420px;
    color: #fff;
    box-shadow: 0 15px 40px rgba(0,0,0,0.7), 0 0 15px rgba(0, 229, 255, 0.4);
    transform: translateY(-30px);
    animation: floatIn 1s ease forwards;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.form-container:hover {
    transform: translateY(-35px);
    box-shadow: 0 20px 50px rgba(0,0,0,0.8), 0 0 25px rgba(0, 229, 255, 0.5);
}

@keyframes floatIn {
    from { opacity: 0; transform: translateY(50px); }
    to { opacity: 1; transform: translateY(0); }
}

/* --- Header --- */
h2 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 28px;
    font-weight: 700;
    letter-spacing: 1px;
    color: #00e5ff;
    text-shadow: 0 0 10px #00e5ff;
    animation: glow 2s infinite alternate;
}

@keyframes glow {
    from { text-shadow: 0 0 8px #00e5ff; }
    to { text-shadow: 0 0 20px #00e5ff; }
}

/* --- Labels & Inputs --- */
label {
    display: block;
    margin-bottom: 5px;
    font-weight: 600;
    font-size: 14px;
}

input[type="text"], select {
    width: 100%;
    padding: 12px;
    margin-bottom: 18px;
    border-radius: 10px;
    border: none;
    font-size: 14px;
    outline: none;
    background: rgba(255,255,255,0.9);
    color: #000;
    transition: 0.3s ease, box-shadow 0.3s ease;
}

input[type="text"]::placeholder {
    color: #555;
}

input[type="text"]:focus, select:focus {
    box-shadow: 0 0 12px #00e5ff;
    background: rgba(255,255,255,1);
}

/* --- Dropdown --- */
select {
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
}

/* --- Buttons --- */
.btn-container {
    text-align: center;
    margin-top: 20px;
}

.btn {
    padding: 12px 28px;
    font-size: 16px;
    font-weight: bold;
    border-radius: 12px;
    border: none;
    cursor: pointer;
    margin-right: 12px;
    color: #fff;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
}

.update-btn {
    background: linear-gradient(135deg, #00b4d8, #0077b6);
    box-shadow: 0 6px 20px rgba(0,0,0,0.5);
}

.update-btn:hover {
    transform: translateY(-4px) scale(1.05);
    box-shadow: 0 12px 30px rgba(0,0,0,0.7);
    background: linear-gradient(135deg, #0077b6, #00b4d8);
}

.cancel-btn {
    background: linear-gradient(135deg, #dc3545, #e74c3c);
    text-decoration: none;
    display: inline-block;
    line-height: normal;
    padding: 12px 28px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.5);
}

.cancel-btn:hover {
    transform: translateY(-4px) scale(1.05);
    box-shadow: 0 12px 30px rgba(0,0,0,0.7);
    background: linear-gradient(135deg, #e74c3c, #dc3545);
}
</style>
</head>
<body>

<div class="form-container">
    <h2>Edit Vehicle Record</h2>

    <form action="ManageVehicleServlet" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= vehicle.getId() %>">

        <label>Owner Name:</label>
        <input type="text" name="ownerName" value="<%= vehicle.getOwnerName() %>" placeholder="Enter owner name" required>

        <label>Model Name:</label>
        <input type="text" name="modelName" value="<%= vehicle.getModelName() %>" placeholder="Enter model name" required>

        <label>Colour:</label>
        <input type="text" name="colour" value="<%= vehicle.getColour() %>" placeholder="Enter colour" required>

        <label>Registration No:</label>
        <input type="text" name="registrationNo" value="<%= vehicle.getRegistrationNo() %>" placeholder="Enter registration number" required>

        <label>Reason:</label>
        <input type="text" name="reason" value="<%= vehicle.getReason() %>" placeholder="Enter reason" required>

        <label>Status:</label>
        <select name="status">
            <option value="Pending" <%= "Pending".equals(vehicle.getStatus()) ? "selected" : "" %>>Pending</option>
            <option value="Under Investigation" <%= "Under Investigation".equals(vehicle.getStatus()) ? "selected" : "" %>>Under Investigation</option>
            <option value="Closed" <%= "Closed".equals(vehicle.getStatus()) ? "selected" : "" %>>Closed</option>
        </select>

        <div class="btn-container">
            <button type="submit" class="btn update-btn">Update</button>
            <a href="ManageVehicleServlet" class="btn cancel-btn">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>

