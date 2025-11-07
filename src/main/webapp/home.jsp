<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Investigation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
       
        body {
            background: url('https://images.unsplash.com/photo-1503376780353-7e6692767b70') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

       
        .page-title {
            text-align: center;
            color: white;
            margin-bottom: 40px;
            text-shadow: 0 2px 10px rgba(0,0,0,0.6);
            font-size: 2.5rem;
            font-weight: 600;
        }

        /* 🃏 Card container */
        .card-container {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
            justify-content: center;
        }

        /* 💎 Stylish Cards */
        .info-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            border-radius: 20px;
            width: 260px;
            text-align: center;
            color: white;
            padding: 30px 20px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            transition: transform 0.4s ease, box-shadow 0.4s ease;
            animation: float 3s ease-in-out infinite;
        }

        /* 🌀 Floating animation */
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }

        /* 🖱️ Hover effects */
        .info-card:hover {
            transform: translateY(-15px) scale(1.05);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.5);
        }

        /* ✍️ Headings inside cards */
        .info-card h3 {
            font-size: 1.4rem;
            margin-bottom: 15px;
        }

        /* 🔘 Buttons */
        .info-card a {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 25px;
            background: #0d6efd;
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-weight: 500;
            transition: 0.3s;
        }

        .info-card a:hover {
            background: #0b5ed7;
            transform: scale(1.05);
        }

        /* 📱 Responsive */
        @media (max-width: 600px) {
            .info-card {
                width: 90%;
            }
        }
    </style>
</head>
<body>
    <div>
        <h1 class="page-title">🚓 Vehicle Investigation System</h1>

        <div class="card-container">
            <!-- 🧑‍💼 Admin Card -->
            <div class="info-card">
                <h3>Admin Login</h3>
                <p>Access the admin dashboard to manage vehicle investigation records securely.</p>
                <a href="index.jsp">Login</a>
            </div>

            <!-- 🌐 Public Card -->
            <div class="info-card">
                <h3>Public Search</h3>
                <p>Check the status of your vehicle investigation quickly and easily.</p>
                <a href="searchPublic.jsp">Search</a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
