<%@ page import="org.tk.entity.Employee" %>
<%
    Employee emp = (Employee) session.getAttribute("employee");

    if (emp == null) {
        response.sendRedirect("login.jsp");
        return;   // 🔴 VERY IMPORTANT
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Home</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .home-box {
            background: white;
            padding: 30px;
            width: 400px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.25);
            text-align: center;
        }

        .home-box h2 {
            color: #333;
            margin-bottom: 15px;
        }

        .home-box p {
            color: #555;
            margin-bottom: 20px;
        }

        .logout-btn {
            padding: 10px 20px;
            background: #e53e3e;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 15px;
            cursor: pointer;
            text-decoration: none;
            font-weight: bold;
        }

        .logout-btn:hover {
            background: #c53030;
        }
    </style>
</head>

<body>

<div class="home-box">
    <h2>Welcome, <%= emp.getName() %> 👋</h2>
    <p>You are successfully logged in.</p>

    <a class="logout-btn" href="logout">Logout</a>
</div>

</body>
</html>
