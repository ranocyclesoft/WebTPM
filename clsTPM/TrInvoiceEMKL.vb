Imports System.Data.SqlClient

Public Class TrInvoiceEMKL
    Public Property Pk As Int64
    Public Property FkOrderEMKL As Int64
    Public Property InvoiceType As String
    Public Property InvoiceDate As DateTime
    Public Property StartDate As DateTime
    Public Property FinishDate As DateTime
    Public Property Search As String
    Public Property Status As String
    Public Property PICBy As String
    Public Property PICBranch As Int64
    Public Property PICPosition As Int64

    Public Function RetrieveAll(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return FillDataSet("InvoiceEMKL_RetrieveAll", data, errorMessage,
            New SqlParameter("@StartDate", StartDate), New SqlParameter("@FinishDate", FinishDate),
            New SqlParameter("@Search", If(Search, String.Empty)), New SqlParameter("@Status", If(Status, String.Empty)))
    End Function

    Public Function RetrieveByPk(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return FillDataSet("InvoiceEMKL_RetrieveByPk", data, errorMessage, New SqlParameter("@Pk", Pk))
    End Function

    Public Function RetrieveStatuses(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return FillDataSet("InvoiceEMKL_RetrieveStatuses", data, errorMessage)
    End Function

    Public Function HasGeneratedInvoice(ByRef hasInvoice As Boolean, ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using cmd As New SqlCommand("SELECT CASE WHEN EXISTS (SELECT 1 FROM dbo.Tr_InvoiceEMKL WHERE Fk_OrderEMKL = @FkOrderEMKL) THEN 1 ELSE 0 END", conn)
                Try
                    cmd.Parameters.Add("@FkOrderEMKL", SqlDbType.BigInt).Value = FkOrderEMKL
                    conn.Open()
                    hasInvoice = Convert.ToBoolean(cmd.ExecuteScalar())
                    Return True
                Catch ex As Exception
                    errorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Public Function Generate(ByRef result As Int64, ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using cmd As New SqlCommand("InvoiceEMKL_Generate", conn)
                Try
                    cmd.CommandType = CommandType.StoredProcedure
                    cmd.Parameters.Add("@FkOrderEMKL", SqlDbType.BigInt).Value = FkOrderEMKL
                    cmd.Parameters.Add("@InvoiceType", SqlDbType.VarChar, 20).Value = InvoiceType
                    cmd.Parameters.Add("@InvoiceDate", SqlDbType.DateTime).Value = InvoiceDate
                    cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                    cmd.Parameters.Add("@PICBranch", SqlDbType.BigInt).Value = PICBranch
                    cmd.Parameters.Add("@PICPosition", SqlDbType.BigInt).Value = PICPosition
                    Dim output = cmd.Parameters.Add("@Result", SqlDbType.BigInt)
                    output.Direction = ParameterDirection.Output
                    conn.Open()
                    cmd.ExecuteNonQuery()
                    result = Convert.ToInt64(output.Value)
                    Return True
                Catch ex As Exception
                    errorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Public Function RecordPrint(ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using cmd As New SqlCommand("InvoiceEMKL_RecordPrint", conn)
                Try
                    cmd.CommandType = CommandType.StoredProcedure
                    cmd.Parameters.Add("@Pk", SqlDbType.BigInt).Value = Pk
                    cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                    conn.Open()
                    cmd.ExecuteNonQuery()
                    Return True
                Catch ex As Exception
                    errorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Private Function FillDataSet(ByVal procedureName As String, ByRef data As DataSet,
                                 ByRef errorMessage As String, ParamArray parameters() As SqlParameter) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using cmd As New SqlCommand(procedureName, conn)
                Try
                    cmd.CommandType = CommandType.StoredProcedure
                    cmd.Parameters.AddRange(parameters)
                    Using adapter As New SqlDataAdapter(cmd)
                        adapter.Fill(data)
                    End Using
                    Return True
                Catch ex As Exception
                    errorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function
End Class
