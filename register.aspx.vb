Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class register
    Inherits System.Web.UI.Page

    'Dim connStr As String = ConfigurationManager.ConnectionStrings("DBConnection").ConnectionString

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)


        If txtName.Text.Trim() = "" Or txtSurname.Text.Trim() = "" Or txtEmail.Text.Trim() = "" Or txtPassword.Text.Trim() = "" Or ddlRole.SelectedValue = "" Then
            ShowMessage("Please fill in all fields")
            Exit Sub
        End If

        Using conn As SqlConnection = DBHelper.GetConnection()


            Dim checkQuery As String = "SELECT COUNT(*) FROM Users WHERE Email = @Email"
            Using checkCmd As New SqlCommand(checkQuery, conn)
                checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())
                conn.Open()
                Dim exists As Integer = Convert.ToInt32(checkCmd.ExecuteScalar())
                conn.Close()

                If exists > 0 Then
                    ShowMessage("Email already exists")
                    Exit Sub
                End If
            End Using

            Dim insertQuery As String = "INSERT INTO Users (UserName, UserLastName, Email, Password, Role) VALUES (@UserName, @UserLastName, @Email, @Password, @Role)"
            Using cmd As New SqlCommand(insertQuery, conn)
                cmd.Parameters.AddWithValue("@UserName", txtName.Text.Trim())
                cmd.Parameters.AddWithValue("@UserLastName", txtSurname.Text.Trim())
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())
                cmd.Parameters.AddWithValue("@Password", HashPassword(txtPassword.Text.Trim()))
                cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue)

                conn.Open()
                cmd.ExecuteNonQuery()
                conn.Close()
            End Using
        End Using


        ClearFields()


        ShowMessage("Registration Successful")

        ' Redirect to login page
        Response.Redirect("login.aspx")

    End Sub

    Private Function HashPassword(password As String) As String
        Using sha As SHA256 = SHA256.Create()
            Dim bytes = Encoding.UTF8.GetBytes(password)
            Dim hash = sha.ComputeHash(bytes)
            Return Convert.ToBase64String(hash)
        End Using
    End Function


    Private Sub ClearFields()
        txtName.Text = ""
        txtSurname.Text = ""
        txtEmail.Text = ""
        txtPassword.Text = ""
        ddlRole.SelectedIndex = 0
    End Sub


    Private Sub ShowMessage(message As String)
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('" & message & "');", True)
    End Sub

End Class