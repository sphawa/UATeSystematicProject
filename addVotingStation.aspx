<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="addVotingStation.aspx.vb" Inherits="SystematicProject.addVotingStation" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Voting Station</title>
    <link rel="stylesheet" type="text/css" href="../styles/site.css" />
    <style type="text/css">
        .input-field {
            width: 188px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

  
    <div class="navbar">
        <a href="userDashboard.aspx">Dashboard</a>
        <a href="profile.aspx">Profile</a>
        <a href="logout.aspx">Logout</a>
    </div>

 
    <div class="page-container">

        <h1>Add Voting Station</h1>

        <div class="card">

            <asp:ScriptManager ID="ScriptManager1" runat="server" />

      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>

        <asp:DropDownList 
            ID="ddlProvince" 
            runat="server" 
            CssClass="input-field"  
            AutoPostBack="True"
            OnSelectedIndexChanged="ddlProvince_SelectedIndexChanged" />

        <asp:DropDownList 
            ID="ddlDistrict" 
            runat="server" 
            CssClass="input-field" 
            AutoPostBack="True"
            OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged" />

        <asp:DropDownList  
            ID="ddlMunicipality" 
            runat="server" 
            CssClass="input-field" 
            AutoPostBack="True"
            OnSelectedIndexChanged="ddlMunicipality_SelectedIndexChanged" />

        <asp:DropDownList  
                ID="ddlVotingStation" 
                runat="server" 
                CssClass="input-field" 
                AutoPostBack="True"/>

        <asp:TextBox  
        ID="txtVDNumber" 
        runat="server" 
        CssClass="input-field" 
        AutoPostBack="True"/>

    </ContentTemplate>
</asp:UpdatePanel>
            <asp:Button ID="btnSave" runat="server" Text="Save Voting Station" CssClass="btn" OnClick="btnSave_Click" />

        </div>

    </div>

    <footer>
        &copy; <%: DateTime.Now.Year %> UAT Election Management System
    </footer>

</form>
</body>
</html>