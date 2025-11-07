<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
String adminUser = (String) session.getAttribute("adminUser");
if(adminUser == null){ 
    response.sendRedirect("index.jsp"); 
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Investigation Dashboard</title>
    <style>
        /* Vehicle investigation themed background */
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('https://www.motortrend.com/uploads/2023/09/every-type-of-car-motortrend.jpg') no-repeat center center/cover;
        }

        /* Semi-transparent glass container */
        .dashboard-container {
            background: rgba(0,0,0,0.65);
            padding: 50px 35px;
            border-radius: 20px;
            width: 380px;
            text-align: center;
            color: #fff;
            box-shadow: 0 8px 30px rgba(0,0,0,0.7);
            animation: fadeIn 1s ease forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px);}
            to { opacity: 1; transform: translateY(0);}
        }

        h2 {
            font-size: 28px;
            margin-bottom: 35px;
            font-weight: bold;
            text-shadow: 0 0 10px #00e5ff;
        }

        /* Buttons styled like vehicle cards */
        button {
            width: 100%;
            padding: 16px;
            margin: 15px 0;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            color: #fff;
            background: linear-gradient(135deg, #ff512f, #dd2476);
            transition: all 0.3s ease;
            box-shadow: 0 5px 20px rgba(0,0,0,0.5);
        }

        button:hover {
            transform: translateY(-6px) scale(1.04);
            box-shadow: 0 12px 30px rgba(0,0,0,0.7);
            background: linear-gradient(135deg, #dd2476, #ff512f);
        }

        button i {
            margin-right: 8px;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <h2>🚔 Vehicle Investigation</h2>

        <!-- Add Vehicle -->
        <form action="registerVehicle.jsp" method="get">
            <button type="submit"><i></i> Add Vehicle</button>
        </form>

        <!-- View / Manage Vehicles -->
        <form action="viewVehicle.jsp" method="get">
            <button type="submit"><i>📋</i> View / Manage Vehicles</button>
        </form>

        <!-- Logout -->
        <form action="LogoutServlet" method="post">
            <button type="submit"><i>🚪</i> Logout</button>
        </form>
    </div>
</body>
</html>
