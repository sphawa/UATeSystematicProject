Public Class userDashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("UserID") Is Nothing Then
            Response.Redirect("login.aspx")
        End If

        Dim Name As String = Session("UserName").ToString()

        lblAgentName.Text = Name

    End Sub

End Class