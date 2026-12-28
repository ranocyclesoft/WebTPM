Imports System.Data.SqlClient

Public Class TrReceiptEMKL
    Public Property StartDate As DateTime
    Public Property FinishDate As DateTime
    Public Property Search As String
    Public Property FkInvoiceEMKL As Int64
    Public Property SentDate As DateTime
    Public Property ReceivedDate As Nullable(Of DateTime)
    Public Property ReceiverName As String
    Public Property Notes As String
    Public Property PICBy As String
    Public Property PICBranch As Int64
    Public Property PICPosition As Int64
    Public Property PkReceiptEMKL As Int64

    Public Function RetrieveAll(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("ReceiptEMKL_RetrieveAll", data, errorMessage, New SqlParameter("@StartDate", StartDate),
                    New SqlParameter("@FinishDate", FinishDate), New SqlParameter("@Search", If(Search, String.Empty)))
    End Function

    Public Function RetrieveEligibleInvoice(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("ReceiptEMKL_RetrieveEligibleInvoice", data, errorMessage)
    End Function

    Public Function RetrieveByPk(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("ReceiptEMKL_RetrieveByPk", data, errorMessage, New SqlParameter("@PkReceiptEMKL", PkReceiptEMKL))
    End Function

    Public Function Update(ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand("ReceiptEMKL_Update", conn)
            Try
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("@PkReceiptEMKL", SqlDbType.BigInt).Value = PkReceiptEMKL
                cmd.Parameters.Add("@SentDate", SqlDbType.DateTime).Value = SentDate
                cmd.Parameters.Add("@ReceivedDate", SqlDbType.DateTime).Value = If(ReceivedDate.HasValue, CType(ReceivedDate.Value, Object), DBNull.Value)
                cmd.Parameters.Add("@ReceiverName", SqlDbType.VarChar, 100).Value = If(ReceiverName, String.Empty)
                cmd.Parameters.Add("@Notes", SqlDbType.VarChar, 500).Value = If(Notes, String.Empty)
                cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                conn.Open() : cmd.ExecuteNonQuery() : Return True
            Catch ex As Exception
                errorMessage = ex.Message : Return False
            End Try
        End Using
    End Function

    Public Function Create(ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand("ReceiptEMKL_Insert", conn)
            Try
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("@FkInvoiceEMKL", SqlDbType.BigInt).Value = FkInvoiceEMKL
                cmd.Parameters.Add("@SentDate", SqlDbType.DateTime).Value = SentDate
                cmd.Parameters.Add("@ReceivedDate", SqlDbType.DateTime).Value = If(ReceivedDate.HasValue, CType(ReceivedDate.Value, Object), DBNull.Value)
                cmd.Parameters.Add("@ReceiverName", SqlDbType.VarChar, 100).Value = If(ReceiverName, String.Empty)
                cmd.Parameters.Add("@Notes", SqlDbType.VarChar, 500).Value = If(Notes, String.Empty)
                cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                cmd.Parameters.Add("@PICBranch", SqlDbType.BigInt).Value = PICBranch
                cmd.Parameters.Add("@PICPosition", SqlDbType.BigInt).Value = PICPosition
                conn.Open() : cmd.ExecuteNonQuery() : Return True
            Catch ex As Exception
                errorMessage = ex.Message : Return False
            End Try
        End Using
    End Function

    Public Function CreateMany(invoiceIds As IEnumerable(Of Int64), ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString)
            conn.Open()
            Using transaction = conn.BeginTransaction()
                Try
                    For Each invoiceId In invoiceIds
                        Using cmd As New SqlCommand("ReceiptEMKL_Insert", conn, transaction)
                            cmd.CommandType = CommandType.StoredProcedure
                            cmd.Parameters.Add("@FkInvoiceEMKL", SqlDbType.BigInt).Value = invoiceId
                            cmd.Parameters.Add("@SentDate", SqlDbType.DateTime).Value = SentDate
                            cmd.Parameters.Add("@ReceivedDate", SqlDbType.DateTime).Value = If(ReceivedDate.HasValue, CType(ReceivedDate.Value, Object), DBNull.Value)
                            cmd.Parameters.Add("@ReceiverName", SqlDbType.VarChar, 100).Value = If(ReceiverName, String.Empty)
                            cmd.Parameters.Add("@Notes", SqlDbType.VarChar, 500).Value = If(Notes, String.Empty)
                            cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                            cmd.Parameters.Add("@PICBranch", SqlDbType.BigInt).Value = PICBranch
                            cmd.Parameters.Add("@PICPosition", SqlDbType.BigInt).Value = PICPosition
                            cmd.ExecuteNonQuery()
                        End Using
                    Next
                    transaction.Commit()
                    Return True
                Catch ex As Exception
                    transaction.Rollback()
                    errorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Private Function Fill(name As String, ByRef data As DataSet, ByRef errorMessage As String, ParamArray parameters() As SqlParameter) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand(name, conn)
            Try
                cmd.CommandType = CommandType.StoredProcedure
                If parameters.Length > 0 Then cmd.Parameters.AddRange(parameters)
                Using adapter As New SqlDataAdapter(cmd) : adapter.Fill(data) : End Using
                Return True
            Catch ex As Exception
                errorMessage = ex.Message : Return False
            End Try
        End Using
    End Function
End Class
