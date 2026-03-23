<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="register.aspx.vb" Inherits="SystematicProject.register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register | UAT Election Portal</title>

    <link rel="stylesheet" type="text/css" href="../styles/site.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    
        
</head>

<body>
<form id="form1" runat="server">

    <div class="form-container">

        <h2>Create Account</h2>

        <asp:TextBox ID="txtName" runat="server" CssClass="textbox" Placeholder="Name" />
        <asp:TextBox ID="txtSurname" runat="server" CssClass="textbox" Placeholder="Surname" />
        <asp:TextBox ID="txtEmail" runat="server" CssClass="textbox" Placeholder="Email" />
        <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" TextMode="Password" Placeholder="Password" />

        <asp:DropDownList ID="ddlRole" runat="server" CssClass="dropdown">
            <asp:ListItem Text="Select Role" Value="" />
            <asp:ListItem Text="Admin" Value="Admin" />
            <asp:ListItem Text="Agent" Value="Party Agent" />
            <asp:ListItem Text="Coordinator" Value="Coordinator" />
        </asp:DropDownList>

        <asp:Button 
            ID="btnRegister" 
            runat="server" 
            Text="Register" 
            CssClass="btn" 
            OnClick="btnRegister_Click" />

    </div>

    <footer style="text-align:center; margin-top:20px; color:#ccc;">
        &copy; <%: DateTime.Now.Year %> UAT Election Management System. All rights reserved.
    </footer>

</form>
</body>
</html>