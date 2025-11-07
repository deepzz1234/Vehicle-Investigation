<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
                url('https://images.unsplash.com/photo-1704476944918-c1258561ebb9?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDE4fHx8ZW58MHx8fHx8') no-repeat center center/cover;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Frosted glass effect container */
        .login-container {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            padding: 45px 35px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.5);
            width: 380px;
            text-align: center;
            animation: fadeIn 1s ease forwards;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(-40px) scale(0.9); }
            100% { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* Glowing heading */
        .login-container h2 {
            margin-bottom: 30px;
            font-size: 28px;
            font-weight: 800;
            letter-spacing: 1px;
            color: #00e5ff;
            text-shadow: 0 0 10px #00e5ff, 0 0 20px #00e5ff, 0 0 40px #00e5ff;
            animation: glowPulse 2.5s infinite alternate;
        }

        @keyframes glowPulse {
            0% { text-shadow: 0 0 5px #00e5ff, 0 0 15px #00e5ff; }
            100% { text-shadow: 0 0 15px #00e5ff, 0 0 30px #00e5ff, 0 0 60px #00e5ff; }
        }

        label {
            display: block;
            text-align: left;
            margin-top: 15px;
            margin-bottom: 5px;
            font-weight: 600;
            font-size: 14px;
            color: #fff;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: none;
            margin-bottom: 15px;
            font-size: 14px;
            background: rgba(255, 255, 255, 0.85);
            color: #000;
            outline: none;
            transition: box-shadow 0.3s, transform 0.2s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            box-shadow: 0 0 10px #00e5ff;
            transform: scale(1.02);
        }

        input[type="submit"] {
            width: 100%;
            padding: 14px;
            background: linear-gradient(45deg, #00e5ff, #0077b6);
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            margin-top: 10px;
            transition: transform 0.3s, background 0.3s, box-shadow 0.3s;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
        }

        input[type="submit"]:hover {
            transform: translateY(-3px) scale(1.03);
            background: linear-gradient(45deg, #0077b6, #00e5ff);
            box-shadow: 0 12px 35px rgba(0,0,0,0.6);
        }

        /* Home link styled like a secondary button */
        .home-link {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #00e5ff;
            font-weight: 600;
            transition: color 0.3s, transform 0.3s;
        }

        .home-link:hover {
            color: #fff;
            transform: scale(1.05);
            text-shadow: 0 0 8px #00e5ff;
        }

        .error-msg {
            color: #ff4d4d;
            margin-top: 12px;
            font-size: 14px;
            background: rgba(255, 0, 0, 0.1);
            padding: 6px;
            border-radius: 6px;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Admin Login</h2>
        <form action="adminlogin" method="post">
            <label>Username:</label>
            <input type="text" name="username" placeholder="Enter username" required>

            <label>Password:</label>
            <input type="password" name="password" placeholder="Enter password" required>

            <input type="submit" value="Login">

            <a class="home-link" href="home.jsp">🏠 Back to Home</a>
        </form>

        <% if(request.getParameter("error") != null){ %>
            <p class="error-msg">Invalid username or password</p>
        <% } %>
    </div>
</body>
</html>

