Imports System.Data.SqlClient
Imports System.Configuration

Public Class DBHelper

    Public Shared Function GetConnection() As SqlConnection
        Dim connStr As String = ConfigurationManager.ConnectionStrings("DBConnection").ConnectionString
        Return New SqlConnection(connStr)
    End Function

End Class