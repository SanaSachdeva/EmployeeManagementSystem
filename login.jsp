<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        /* Keeping your existing styles */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, Helvetica, sans-serif; }
        body { height: 100vh; display: flex; justify-content: center; align-items: center; background: linear-gradient(135deg, #43cea2, #185a9d); }
        .login-box { background: #ffffff; padding: 30px; width: 380px; border-radius: 10px; box-shadow: 0 12px 25px rgba(0,0,0,0.25); }
        .login-box h2 { text-align: center; margin-bottom: 20px; color: #333; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 6px; font-weight: bold; color: #555; }
        .form-group input { width: 100%; padding: 10px; border-radius: 5px; border: 1px solid #ccc; font-size: 14px; }
        .form-group input:focus { border-color: #185a9d; outline: none; }
        .login-btn { width: 100%; padding: 10px; background: #185a9d; border: none; color: white; font-size: 16px; font-weight: bold; border-radius: 5px; cursor: pointer; transition: background 0.3s; }
        .login-btn:hover { background: #144a86; }
        .register-link { text-align: center; margin-top: 15px; }
        .register-link a { color: #185a9d; font-weight: bold; text-decoration: none; }
        .register-link a:hover { text-decoration: underline; }
        .error-msg { color: red; text-align: center; margin-bottom: 10px; font-size: 14px; }
    </style>
</head>
<body>

<div class="login-box">
    <h2>Login</h2>

    <% String error = request.getParameter("error");
       if(error != null) { %>
        <p class="error-msg"><%= error %></p>
    <% } %>

    <form action="login" method="post">

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="login-btn">Login</button>
    </form>

    <div class="register-link">
        <p>Don't have an account? <a href="register.html">Register</a></p>
    </div>
</div>

</body>
</html>