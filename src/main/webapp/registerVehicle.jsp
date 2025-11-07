<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
String adminUser = (String) session.getAttribute("adminUser");
if (adminUser == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Vehicle Investigation</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background: url('https://www.grandmotorstoyota.com.au/media-files/page-builder/content-pieces/4f8439ba-fdd9-4a44-99d8-4bae94fc274a/image.jpg') no-repeat center center/cover;
        }

        .form-container {
            background: rgba(0,0,0,0.35);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            padding: 40px 30px;
            border-radius: 20px;
            width: 380px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.5);
            color: #fff;
            animation: slideIn 1s ease forwards;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 24px;
            text-shadow: 0 0 8px #00e5ff;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input[type="text"], select {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border: none;
            font-size: 14px;
            outline: none;
            background: rgba(255,255,255,0.15);
            color: #fff;
        }

        select option {
            background: rgba(0,0,0,0.5);
            color: #fff;
        }

        input[type="text"]::placeholder {
            color: #ddd;
        }

        input[type="text"]:focus, select:focus {
            box-shadow: 0 0 6px #00e5ff;
            background: rgba(255,255,255,0.25);
        }

        input[type="submit"] {
            width: 100%;
            padding: 14px;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 12px;
            background: linear-gradient(45deg, #00b4d8, #0077b6);
            color: #fff;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0,0,0,0.4);
        }

        input[type="submit"]:hover {
            transform: translateY(-4px) scale(1.02);
            box-shadow: 0 10px 25px rgba(0,0,0,0.6);
            background: linear-gradient(45deg, #0077b6, #00b4d8);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-weight: bold;
            color: #00e5ff;
            text-decoration: none;
            transition: 0.3s;
        }

        .back-link:hover {
            text-decoration: underline;
            color: #00b4d8;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Add Vehicle Investigation</h2>
        <form action="addvehicle" method="post">
            <label>Owner Name:</label>
            <input type="text" name="owner_name" placeholder="Enter owner name" required>

            <label>Model Name:</label>
            <input type="text" name="model_name" placeholder="Enter model name" required>

            <label>Colour:</label>
            <input type="text" name="colour" placeholder="Enter colour" required>

            <label>Registration Number:</label>
            <input type="text" name="registration_no" placeholder="Enter registration number" required>

            <label>Reason:</label>
            <input type="text" name="reason" placeholder="Enter reason" required>

            <label>Status:</label>
            <select name="status" required>
                <option value="">-- Select Status --</option>
                <option value="Pending">Pending</option>
                <option value="Under Investigation">Under Investigation</option>
                <option value="Closed">Closed</option>
            </select>

            <input type="submit" value="Add Vehicle">
        </form>
        <a class="back-link" href="admin.jsp">← Back to Dashboard</a>
    </div>
</body>
</html>

