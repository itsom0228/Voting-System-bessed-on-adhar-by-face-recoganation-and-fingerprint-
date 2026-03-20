<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Register</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{
            height:100vh;
            background: linear-gradient(135deg,#667eea,#764ba2,#ff6a00,#ee0979);
            background-size:400% 400%;
            animation:bg 10s infinite;
            display:flex;
            justify-content:center;
            align-items:center;
        }

        @keyframes bg{
            0%{background-position:0% 50%;}
            50%{background-position:100% 50%;}
            100%{background-position:0% 50%;}
        }

        .box{
            width:400px;
            padding:30px;
            border-radius:20px;
            background:rgba(255,255,255,0.1);
            backdrop-filter:blur(20px);
            box-shadow:0 10px 40px rgba(0,0,0,0.4);
            color:white;
            animation:fade 1s ease;
        }

        @keyframes fade{
            from{opacity:0; transform:translateY(30px);}
            to{opacity:1;}
        }

        h2{
            text-align:center;
            margin-bottom:20px;
        }

        .input-box{
            position:relative;
            margin:15px 0;
        }

        .input-box input, .input-box select{
            width:100%;
            padding:12px;
            border:none;
            border-radius:10px;
            outline:none;
            background:rgba(255,255,255,0.2);
            color:white;
        }

        .input-box i{
            position:absolute;
            right:10px;
            top:12px;
        }

        .btn{
            width:100%;
            padding:12px;
            border:none;
            border-radius:10px;
            background:#ff6a00;
            color:white;
            font-size:16px;
            cursor:pointer;
            transition:0.3s;
        }

        .btn:hover{
            transform:scale(1.05);
            background:#ff3d00;
        }

        .strength{
            font-size:12px;
            margin-top:5px;
        }

        .loader{
            display:none;
            text-align:center;
            margin-top:10px;
        }

        .loader span{
            width:8px;
            height:8px;
            margin:2px;
            background:white;
            border-radius:50%;
            display:inline-block;
            animation:bounce 0.6s infinite alternate;
        }

        .loader span:nth-child(2){animation-delay:0.2s;}
        .loader span:nth-child(3){animation-delay:0.4s;}

        @keyframes bounce{
            to{transform:translateY(-6px);}
        }

        .error{
            color:#ff4d4d;
            text-align:center;
        }
    </style>
</head>

<body>

<div class="box">

    <h2>Admin Register 🚀</h2>

    <div class="error">${errormsg}</div>

    <form action="register" method="post" onsubmit="return validateForm()">

        <!-- USERNAME -->
        <div class="input-box">
            <input type="text" name="username" placeholder="Username" required>
            <i class="fa fa-user"></i>
        </div>

        <!-- EMAIL -->
        <div class="input-box">
            <input type="text" name="email" placeholder="Email" required>
            <i class="fa fa-envelope"></i>
        </div>

        <!-- PASSWORD -->
        <div class="input-box">
            <input type="password" id="password" name="password" onkeyup="checkStrength()" placeholder="Password" required>
            <i class="fa fa-eye" onclick="togglePassword('password')"></i>
            <div class="strength" id="strength"></div>
        </div>

        <!-- CONFIRM PASSWORD -->
        <div class="input-box">
            <input type="password" id="confirmPassword" placeholder="Confirm Password" required>
            <i class="fa fa-eye" onclick="togglePassword('confirmPassword')"></i>
        </div>

        <!-- ROLE -->
        <div class="input-box">
            <select name="role" required>
                <option value="">Select Role</option>
                <option value="SUPER_ADMIN">Super Admin 👑</option>
                <option value="ADMIN">Admin 🧑‍💼</option>
            </select>
        </div>

        <button class="btn">Register</button>

        <div class="loader" id="loader">
            <span></span><span></span><span></span>
        </div>

    </form>

</div>

<script>
function togglePassword(id){
    let field=document.getElementById(id);
    field.type=field.type==="password"?"text":"password";
}

function checkStrength(){
    let pass=document.getElementById("password").value;
    let strength=document.getElementById("strength");

    if(pass.length<6){
        strength.innerHTML="Weak ❌";
        strength.style.color="red";
    }
    else if(pass.length<10){
        strength.innerHTML="Medium ⚠️";
        strength.style.color="orange";
    }
    else{
        strength.innerHTML="Strong 💪";
        strength.style.color="lightgreen";
    }
}

function validateForm(){
    let pass=document.getElementById("password").value;
    let confirm=document.getElementById("confirmPassword").value;

    if(pass!==confirm){
        alert("Passwords do not match ❌");
        return false;
    }

    document.getElementById("loader").style.display="block";
    return true;
}
</script>

</body>
</html>