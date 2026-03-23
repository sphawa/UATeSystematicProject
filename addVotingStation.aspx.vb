Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class addVotingStation
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        ' If Session("UserID") Is Nothing Then
        'Response.Redirect("login.aspx")
        ' End If

        If Not IsPostBack Then
            LoadProvinces()
        End If

    End Sub

    Private Sub LoadProvinces()

        Using conn As SqlConnection = DBHelper.GetConnection()

            Dim query As String = "SELECT ProvinceID, ProvinceName FROM tblProvince"

            Using cmd As New SqlCommand(query, conn)
                conn.Open()
                ddlProvince.DataSource = cmd.ExecuteReader()
                ddlProvince.DataTextField = "ProvinceName"
                ddlProvince.DataValueField = "ProvinceID"
                ddlProvince.DataBind()
            End Using

        End Using

        ddlProvince.Items.Insert(0, New ListItem("-- Select Province --", "0"))

    End Sub

    Protected Sub ddlProvince_SelectedIndexChanged(sender As Object, e As EventArgs)

        ddlDistrict.Items.Clear()
        ddlMunicipality.Items.Clear()

        Using conn As SqlConnection = DBHelper.GetConnection()

            Dim query As String = "SELECT DistrictID, DistrictName FROM tblDistrict WHERE ProvinceID=@ProvinceID"

            Using cmd As New SqlCommand(query, conn)

                cmd.Parameters.AddWithValue("@ProvinceID", ddlProvince.SelectedValue)

                conn.Open()
                ddlDistrict.DataSource = cmd.ExecuteReader()
                ddlDistrict.DataTextField = "DistrictName"
                ddlDistrict.DataValueField = "DistrictID"
                ddlDistrict.DataBind()

            End Using

        End Using

        ddlDistrict.Items.Insert(0, New ListItem("-- Select District --", "0"))

    End Sub

    Protected Sub ddlDistrict_SelectedIndexChanged(sender As Object, e As EventArgs)

        ddlMunicipality.Items.Clear()

        Using conn As SqlConnection = DBHelper.GetConnection()

            Dim query As String = "SELECT MunicipalityID, MunicipalityName FROM tblMunicipality WHERE DistrictID=@DistrictID"

            Using cmd As New SqlCommand(query, conn)

                cmd.Parameters.AddWithValue("@DistrictID", ddlDistrict.SelectedValue)

                conn.Open()
                ddlMunicipality.DataSource = cmd.ExecuteReader()
                ddlMunicipality.DataTextField = "MunicipalityName"
                ddlMunicipality.DataValueField = "MunicipalityID"
                ddlMunicipality.DataBind()

            End Using

        End Using

        ddlMunicipality.Items.Insert(0, New ListItem("-- Select Municipality --", "0"))

    End Sub

    Protected Sub ddlMunicipality_SelectedIndexChanged(sender As Object, e As EventArgs)

        ddlVotingStation.Items.Clear()

        Using conn As SqlConnection = DBHelper.GetConnection()

            Dim query As String = "SELECT StationID, StationName,VDNumber 
                              FROM tblVotingStation 
                              WHERE MunicipalityID=@MunicipalityID"

            Using cmd As New SqlCommand(query, conn)

                cmd.Parameters.AddWithValue("@MunicipalityID", ddlMunicipality.SelectedValue)

                conn.Open()
                ddlVotingStation.DataSource = cmd.ExecuteReader()
                ddlVotingStation.DataTextField = "StationName"
                txtVDNumber.Text = "VDNumber"
                ddlVotingStation.DataValueField = "StationID"
                ddlVotingStation.DataBind()

            End Using

        End Using

        ddlVotingStation.Items.Insert(0, New ListItem("-- Select Voting Station --", "0"))

    End Sub
    Protected Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click




        If ddlVotingStation.SelectedValue = "0" Or ddlMunicipality.SelectedValue = "0" Then
            ' ShowMessage("Please complete all required fields")
            Exit Sub
        End If


        Try
            Using conn As SqlConnection = DBHelper.GetConnection()

                Dim query As String = "INSERT INTO tblVotingStation (Province, District, Municipality, StationName, VDNumber,WardNbr) 
                                  VALUES (@Province, @District, @Municipality, @StationName,@VDNumber,@WardNbr)"

                Using cmd As New SqlCommand(query, conn)

                    cmd.Parameters.AddWithValue("@Province", ddlProvince.SelectedItem)
                    cmd.Parameters.AddWithValue("@District", ddlDistrict.SelectedItem)
                    cmd.Parameters.AddWithValue("@Municipality", ddlMunicipality.SelectedItem)
                    cmd.Parameters.AddWithValue("@StationName", ddlVotingStation.SelectedItem)
                    cmd.Parameters.AddWithValue("@VDNumber", ddlVotingStation.SelectedItem)
                    cmd.Parameters.AddWithValue("@WardNbr", ddlVotingStation.SelectedItem)

                    conn.Open()
                    cmd.ExecuteNonQuery()

                End Using

            End Using

            ' Success message
            'ShowMessage("Voting Station Added Successfully")

            ' Clear fields
            ddlVotingStation.Items.Clear()
            ddlProvince.SelectedIndex = 0
            ddlDistrict.Items.Clear()
            ddlMunicipality.Items.Clear()

        Catch ex As Exception
            ' ShowMessage("Error: " & ex.Message)
        End Try

    End Sub
End Class