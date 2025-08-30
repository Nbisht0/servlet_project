<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | EventHub</title>
    <link rel="stylesheet" href="css/logindesign.css">
</head>
<body>
    <div class="form-container">
        <h2>Login</h2>
        <form action="login" method="post">
            <label>Email:</label>
            <input type="email" name="email" required>
            
            <label>Password:</label>
            <input type="password" name="password" required>
            
            <button type="submit">Login</button>
        </form>
        <p>Don’t have an account? <a href="register.jsp">Register here</a></p>
    </div>
</body>
</html>
