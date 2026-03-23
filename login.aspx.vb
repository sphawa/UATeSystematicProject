Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class login
    Inherits System.Web.UI.Page

    Protected Sub btnLogin_Click1(sender As Object, e As EventArgs) Handles btnLogin.Click
        If txtEmail.Text.Trim() = "" Or txtPassword.Text.Trim() = "" Then
            ShowMessage("Enter email and password")
            Exit Sub
        End If

        Dim hashedPassword As String = HashPassword(txtPassword.Text.Trim())

        Using conn As SqlConnection = DBHelper.GetConnection()

            Dim query As String = "SELECT UserID, UserName, Role FROM Users WHERE Email=@Email "

            Using cmd As New SqlCommand(query, conn)

                cmd.Parameters.Add("@Email", SqlDbType.VarChar).Value = txtEmail.Text.Trim()
                ' cmd.Parameters.Add("@Password", SqlDbType.VarChar).Value = hashedPassword

                conn.Open()

                Using reader As SqlDataReader = cmd.ExecuteReader()

                    If reader.HasRows Then

                        reader.Read()

                        Session("UserID") = reader("UserID").ToString()
                        Session("UserName") = reader("UserName").ToString()
                        Session("Role") = reader("Role").ToString()

                        Dim role As String = reader("Role").ToString()

                        Select Case role.ToLower()

                            Case "admin"
                                Response.Redirect("AdminDashboard.aspx")

                            Case "party agent"
                                Response.Redirect("userDashboard.aspx")

                            Case "coordinator"
                                Response.Redirect("CoordinatorDashboard.aspx")

                            Case Else
                                ShowMessage("Unknown role")

                        End Select

                    Else
                        ShowMessage("Invalid email or password")
                    End If

                End Using
            End Using
        End Using
    End Sub
    Private Function HashPassword(password As String) As String
        Using sha As SHA256 = SHA256.Create()
            Dim bytes = Encoding.UTF8.GetBytes(password)
            Dim hash = sha.ComputeHash(bytes)
            Return Convert.ToBase64String(hash)
        End Using
    End Function


    Private Sub ShowMessage(msg As String)
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('" & msg & "');", True)
    End Sub


End Class