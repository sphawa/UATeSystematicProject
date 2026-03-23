<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="login.aspx.vb" Inherits="SystematicProject.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login | UAT Election Portal</title>
    <link rel="stylesheet" type="text/css" href="../styles/site.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

<style>

body {
    font-family: 'Segoe UI';
    color: #fff;
    margin: 0;
    height: 100vh;
    background: url('../images/logo.jpeg') no-repeat center center fixed;
    background-size: cover;
}

body::before {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(3px);
    z-index: -1;
}

.navbar {
    display: flex;
    justify-content: center;
    gap: 25px;
    background-color: rgba(0,0,0,0.6);
    padding: 12px 0;
    position: fixed;
    width: 100%;
}

.form-container {
    width: 400px;
    margin: 150px auto;
    background: rgba(0,0,0,0.7);
    padding: 40px;
    border-radius: 12px;
    text-align: center;
}

.textbox {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    border-radius: 8px;
    border: none;
}

.btn {
    background-color: #00cc99;
    border: none;
    padding: 12px;
    width: 100%;
    margin-top: 20px;
    border-radius: 25px;
    font-weight: bold;
    cursor: pointer;
}

.btn:hover {
    background-color: #009973;
}

</style>
</head>

<body>
<form id="form1" runat="server">

<div class="navbar">
    <a href="index.aspx">Home</a>
    <a href="register.aspx">Register</a>
</div>

<div class="form-container">

    <h2>Login</h2>

    <asp:TextBox ID="txtEmail" runat="server" CssClass="textbox" Placeholder="Email" required=""/>

    <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" TextMode="Password" Placeholder="Password" required=""/>

    <asp:Button   ID="btnLogin" runat="server" Text="Login"  CssClass="btn" />

</div>

     <footer>
            &copy; <%: DateTime.Now.Year %> UAT Election Management System. All rights reserved.
        </footer>
</form>

</body>
</html>
