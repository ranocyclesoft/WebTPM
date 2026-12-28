Imports System.Data.SqlClient

Public Class TrPaymentEMKL
    Public Property StartDate As DateTime
    Public Property FinishDate As DateTime
    Public Property Search As String
    Public Property PaymentNo As String
    Public Property PaymentDate As DateTime
    Public Property FkBank As Integer
    Public Property AmountIDR As Decimal
    Public Property AmountUSD As Decimal
    Public Property AdminFeeIDR As Decimal
    Public Property HasStampDuty As Boolean
    Public Property PaymentMethod As String
    Public Property Notes As String
    Public Property InvoiceIds As String
    Public Property PICBy As String
    Public Property PICBranch As Int64
    Public Property PICPosition As Int64
    Public Property ReportYear As Integer
    Public Property ReportMonth As Integer
    Public Property ReportStatus As String

    Public Function RetrieveAll(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("PaymentEMKL_RetrieveAll", data, errorMessage,
                    New SqlParameter("@StartDate", StartDate), New SqlParameter("@FinishDate", FinishDate),
                    New SqlParameter("@Search", If(Search, String.Empty)))
    End Function

    Public Function RetrieveEligibleInvoice(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("PaymentEMKL_RetrieveEligibleInvoice", data, errorMessage)
    End Function

    Public Function RetrieveReport(ByRef data As DataSet, ByRef errorMessage As String) As Boolean
        Return Fill("PaymentEMKL_Report", data, errorMessage,
                    New SqlParameter("@ReportYear", ReportYear), New SqlParameter("@ReportMonth", ReportMonth),
                    New SqlParameter("@Status", ReportStatus))
    End Function

    Public Function Create(ByRef errorMessage As String) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand("PaymentEMKL_Insert", conn)
            Try
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("@PaymentNo", SqlDbType.VarChar, 50).Value = PaymentNo
                cmd.Parameters.Add("@PaymentDate", SqlDbType.DateTime).Value = PaymentDate
                cmd.Parameters.Add("@FkBank", SqlDbType.Int).Value = If(FkBank > 0, CType(FkBank, Object), DBNull.Value)
                cmd.Parameters.Add("@AmountIDR", SqlDbType.Decimal).Value = AmountIDR
                cmd.Parameters.Add("@AmountUSD", SqlDbType.Decimal).Value = AmountUSD
                cmd.Parameters.Add("@AdminFeeIDR", SqlDbType.Decimal).Value = AdminFeeIDR
                cmd.Parameters.Add("@HasStampDuty", SqlDbType.Bit).Value = HasStampDuty
                cmd.Parameters.Add("@PaymentMethod", SqlDbType.VarChar, 10).Value = PaymentMethod
                cmd.Parameters.Add("@Notes", SqlDbType.VarChar, 500).Value = If(Notes, String.Empty)
                cmd.Parameters.Add("@InvoiceIds", SqlDbType.VarChar, -1).Value = InvoiceIds
                cmd.Parameters.Add("@PIC", SqlDbType.VarChar, 50).Value = PICBy
                cmd.Parameters.Add("@PICBranch", SqlDbType.BigInt).Value = PICBranch
                cmd.Parameters.Add("@PICPosition", SqlDbType.BigInt).Value = PICPosition
                conn.Open()
                cmd.ExecuteNonQuery()
                Return True
            Catch ex As Exception
                errorMessage = ex.Message
                Return False
            End Try
        End Using
    End Function

    Private Function Fill(name As String, ByRef data As DataSet, ByRef errorMessage As String, ParamArray parameters() As SqlParameter) As Boolean
        Using conn As New SqlConnection(OverrideVariable._TPMConnectionString), cmd As New SqlCommand(name, conn)
            Try
                cmd.CommandType = CommandType.StoredProcedure
                If parameters.Length > 0 Then cmd.Parameters.AddRange(parameters)
                Using adapter As New SqlDataAdapter(cmd)
                    adapter.Fill(data)
                End Using
                Return True
            Catch ex As Exception
                errorMessage = ex.Message
                Return False
            End Try
        End Using
    End Function
End Class
