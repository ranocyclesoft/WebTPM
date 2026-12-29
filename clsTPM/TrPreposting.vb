Imports System.Data.SqlClient

Public Class TrPreposting
    Public Property decIndex As Long
    Public Property StartDate As DateTime
    Public Property FinishDate As DateTime
    Public Property PrePostCodeForm As String
    Public Property PrePostTransactionNo As String
    Public Property PrePostCustomerCode As String
    Public Property PrePostDescription As String

    Public Function RetrievePrePostingbyFilter(ByRef dsData As DataSet, ByRef strErrorMessage As String) As Boolean
        Using connection As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using command As New SqlCommand("PrePosting_RetrievebyFilter", connection)
                Try
                    command.CommandType = CommandType.StoredProcedure
                    command.Parameters.Add("@dtDate", SqlDbType.DateTime).Value = StartDate
                    command.Parameters.Add("@dtEndDate", SqlDbType.DateTime).Value = FinishDate
                    command.Parameters.Add("@CodeForm", SqlDbType.VarChar, 25).Value = If(PrePostCodeForm, String.Empty)
                    command.Parameters.Add("@TransactionNo", SqlDbType.VarChar, 25).Value = If(PrePostTransactionNo, String.Empty)
                    Using adapter As New SqlDataAdapter(command)
                        adapter.Fill(dsData)
                    End Using
                    Return True
                Catch ex As Exception
                    strErrorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Public Shared Function UpdatePrePosting(ByVal postings As IEnumerable(Of TrPreposting), ByVal inputBy As String, ByRef strErrorMessage As String) As Boolean
        Using connection As New SqlConnection(OverrideVariable._TPMConnectionString)
            connection.Open()
            Using transaction = connection.BeginTransaction()
                Try
                    For Each posting In postings
                        Using command As New SqlCommand("PrePosting_Update", connection, transaction)
                            command.CommandType = CommandType.StoredProcedure
                            AddPostingParameters(command, posting)
                            command.Parameters.Add("@Inputby", SqlDbType.VarChar, 15).Value = inputBy
                            command.Parameters.Add("@Index", SqlDbType.BigInt).Value = posting.decIndex
                            command.ExecuteNonQuery()
                        End Using
                    Next
                    transaction.Commit()
                    Return True
                Catch ex As Exception
                    transaction.Rollback()
                    strErrorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Public Function PostPrePosting(ByVal inputBy As String, ByRef strErrorMessage As String) As Boolean
        Using connection As New SqlConnection(OverrideVariable._TPMConnectionString)
            Using command As New SqlCommand("PrePosting_Posting", connection)
                Try
                    command.CommandType = CommandType.StoredProcedure
                    AddPostingParameters(command, Me)
                    command.Parameters.Add("@Inputby", SqlDbType.VarChar, 15).Value = inputBy
                    connection.Open()
                    command.ExecuteNonQuery()
                    Return True
                Catch ex As Exception
                    strErrorMessage = ex.Message
                    Return False
                End Try
            End Using
        End Using
    End Function

    Private Shared Sub AddPostingParameters(ByVal command As SqlCommand, ByVal posting As TrPreposting)
        command.Parameters.Add("@Form", SqlDbType.VarChar, 25).Value = If(posting.PrePostCodeForm, String.Empty)
        command.Parameters.Add("@TransactionNo", SqlDbType.VarChar, 25).Value = If(posting.PrePostTransactionNo, String.Empty)
        command.Parameters.Add("@CustomerCode", SqlDbType.VarChar, 10).Value = If(posting.PrePostCustomerCode, String.Empty)
        command.Parameters.Add("@Description", SqlDbType.VarChar, 100).Value = If(posting.PrePostDescription, String.Empty)
    End Sub
End Class
