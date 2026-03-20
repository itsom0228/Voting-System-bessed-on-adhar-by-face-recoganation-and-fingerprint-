<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            background: linear-gradient(-45deg, #6a11cb, #2575fc, #ff6a00, #ee0979);
            background-size: 400% 400%;
            animation: gradientBG 10s ease infinite;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        @keyframes gradientBG {
            0% {background-position: 0% 50%;}
            50% {background-position: 100% 50%;}
            100% {background-position: 0% 50%;}
        }

        .login-box {
            backdrop-filter: blur(15px);
            background: rgba(255, 255, 255, 0.1);
            padding: 40px;
            width: 350px;
            border-radius: 15px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.3);
            color: white;
            text-align: center;
            animation: fadeIn 1s ease;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        h2 {
            margin-bottom: 20px;
        }

        .error {
            color: #ff4d4d;
            margin-bottom: 10px;
        }

        .input-group {
            position: relative;
            margin: 20px 0;
        }

        .input-group input {
            width: 100%;
            padding: 12px 40px 12px 12px;
            border: none;
            border-radius: 10px;
            outline: none;
        }

        .input-group i {
            position: absolute;
            right: 10px;
            top: 12px;
            color: #555;
        }

        .toggle-password {
            cursor: pointer;
        }

        .login-btn {
            width: 100%;
            padding: 12px;
            background: #ff6a00;
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: #ff3d00;
            transform: scale(1.05);
        }

        .extra {
            margin-top: 15px;
            font-size: 14px;
        }

        .extra a {
            color: #fff;
            text-decoration: none;
        }

        .extra a:hover {
            text-decoration: underline;
        }

        .loader {
            display: none;
            margin-top: 10px;
        }

        .loader div {
            width: 10px;
            height: 10px;
            background: white;
            display: inline-block;
            margin: 2px;
            border-radius: 50%;
            animation: bounce 0.6s infinite alternate;
        }

        .loader div:nth-child(2) { animation-delay: 0.2s; }
        .loader div:nth-child(3) { animation-delay: 0.4s; }

        @keyframes bounce {
            to { transform: translateY(-8px); }
        }
    </style>
</head>

<body>

<div class="login-box">
    <h2>Welcome Back 👋</h2>

    <div class="error">${errormsg}</div>

    <form action="login" method="post" onsubmit="showLoader()">

        <div class="input-group">
            <input type="text" name="username" placeholder="Username" required>
            <i class="fa fa-user"></i>
        </div>

        <div class="input-group">
            <input type="password" id="password" name="password" placeholder="Password" required>
            <i class="fa fa-eye toggle-password" onclick="togglePassword()"></i>
        </div>

        <button class="login-btn">Login</button>

        <!-- Loader Animation -->
        <div class="loader" id="loader">
            <div></div><div></div><div></div>
        </div>

    </form>

    <div class="extra">
        <p><a href="#">Forgot Password?</a></p>
        <p><a href="registerpage">Create Account</a></p>
    </div>
</div>

<script>
    function togglePassword() {
        let pass = document.getElementById("password");
        pass.type = pass.type === "password" ? "text" : "password";
    }

    function showLoader() {
        document.getElementById("loader").style.display = "block";
    }
</script>

</body>
</html>