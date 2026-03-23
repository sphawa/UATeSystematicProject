<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="index.aspx.vb" Inherits="SystematicProject.index" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Welcome | UAT Election Portal</title>    
    <link rel="stylesheet" type="text/css" href=".../styles/site.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #fff;
            margin: 0;
            padding: 0;
            height: 100vh;
            background: url('../images/logo.jpeg') no-repeat center center fixed;
            background-size: cover;
        }

        /* Overlay effect */
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.65);
            backdrop-filter: blur(3px);
            z-index: -1;
        }

        .navbar {
            display: flex;
            justify-content: center;
            gap: 25px;
            background-color: rgba(0, 0, 0, 0.6);
            padding: 12px 0;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        .navbar a {
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
            transition: 0.3s;
            padding: 6px 12px;
            border-radius: 5px;
        }

        .navbar a:hover {
            background: rgba(255,255,255,0.2);
        }

        .welcome-container {
            margin-top: 150px;
            text-align: center;
            color: #fff;
        }

        .welcome-container h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .welcome-container p {
            font-size: 18px;
            color: #e0e0e0;
            margin-bottom: 40px;
        }

        .btn {
    background: linear-gradient(to right, #8B0000, #5a0000); /* dark red gradient */
    color: #fff;
    padding: 12px 25px;
    border: none;
    border-radius: 25px;
    font-size: 16px;
    font-weight: bold;
    margin: 10px;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
}

.btn:hover {
    background: linear-gradient(to right, #a30000, #730000);
    transform: scale(1.05);
}
        footer {
            position: absolute;
            bottom: 10px;
            width: 100%;
            text-align: center;
            color: #ccc;
            font-size: 14px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="navbar">
            <a href="index.aspx">Home</a>
            <a href="login.aspx">Login</a>
            <a href="register.aspx">Register</a>
            <a href="about.aspx">About</a>
        </div>

        <div class="welcome-container">
            <h1>Welcome to the UAT Election Portal</h1>
            <p>Manage your election activities, submissions, and reports — all in one secure place.</p>

            <a href="login.aspx" class="btn"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
            <a href="register.aspx" class="btn"><i class="fa-solid fa-user-plus"></i> Register</a>
        </div>

        <footer>
            &copy; <%: DateTime.Now.Year %> UAT Election Management System. All rights reserved.
        </footer>

    </form>
</body>
</html>
