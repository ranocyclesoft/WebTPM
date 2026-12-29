Partial Public Class COATransaction
    Inherits System.Web.UI.Page
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If IsPostBack Then Return
        Dim ds As New System.Data.DataSet()
        Dim message As String = String.Empty
        Try
            Dim source As New clsTPM.TrCOAParameter()
            If Not source.GetHeaderFormCOATransactionParameter(ds, message) OrElse ds.Tables.Count = 0 Then
                lblWarning.Text = "Failed Load data."
                pnlWarning.Visible = True
                Return
            End If
            Dim headers = ds.Tables(0)
            Dim field As System.Data.DataColumn = Nothing
            For Each name In {"HeaderForm", "FormName", "Form", "Module"}
                If headers.Columns.Contains(name) Then
                    field = headers.Columns(name)
                    Exit For
                End If
            Next
            If field Is Nothing AndAlso headers.Columns.Count = 1 Then field = headers.Columns(0)
            If field Is Nothing Then
                lblWarning.Text = "Failed Load data."
                pnlWarning.Visible = True
                Return
            End If
            For Each row As System.Data.DataRow In headers.Rows
                Dim form = Convert.ToString(row(field)).Trim()
                If form.Length > 0 AndAlso ddlModule.Items.FindByValue(form) Is Nothing Then
                    ddlModule.Items.Add(New System.Web.UI.WebControls.ListItem(form, form))
                End If
            Next
            BindTransactions()
        Catch ex As Exception
            lblWarning.Text = "Error COATransaction: " & ex.ToString()
            pnlWarning.Visible = True
        End Try
    End Sub
    Private Sub ddlModule_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlModule.SelectedIndexChanged
        BindTransactions()
    End Sub

    Private Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        Dim changes As New System.Collections.Generic.List(Of clsTPM.TrCOAParameter)
        Dim seen As New System.Collections.Generic.HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
        For Each item As System.Web.UI.WebControls.RepeaterItem In rptData.Items
            Dim form = DirectCast(item.FindControl("rowForm"), System.Web.UI.WebControls.Label).Text
            Dim trans = DirectCast(item.FindControl("rowTransaction"), System.Web.UI.WebControls.Label).Text
            Dim code = DirectCast(item.FindControl("txtCOACode"), System.Web.UI.WebControls.TextBox).Text
            Dim descr = DirectCast(item.FindControl("txtDescription"), System.Web.UI.WebControls.TextBox).Text
            If String.IsNullOrWhiteSpace(form) OrElse String.IsNullOrWhiteSpace(trans) OrElse
                form.Length > 50 OrElse trans.Length > 50 OrElse code.Length > 50 OrElse descr.Length > 200 OrElse
                Not seen.Add(form.Trim() & ChrW(0) & trans.Trim()) Then
                lblWarning.Text = "Save dibatalkan: kunci Form/Transaction kosong atau duplikat, atau teks terlalu panjang."
                pnlWarning.Visible = True
                Return
            End If
            changes.Add(New clsTPM.TrCOAParameter With {.Form = form, .COATransaction = trans, .COACode = code, .Description = descr})
        Next
        Dim saved As Integer = 0
        For Each change In changes
            Dim message As String = String.Empty
            If Not change.EditCOATransactionParameter(message) Then
                System.Diagnostics.Trace.TraceError("EditCOATransactionParameter: " & message)
                lblWarning.Text = "Save failed. " & saved.ToString() & " rows."
                pnlWarning.Visible = True
                Return
            End If
            saved += 1
        Next
        If saved = 0 Then
            lblWarning.Text = "No data to save."
            pnlWarning.Visible = True
        Else
            lblsuccess.Text = "Saved data to database: " & saved.ToString() & " rows."
            pnlSuccess.Visible = True
        End If
    End Sub

    Private Sub BindTransactions()
        Dim ds As New System.Data.DataSet()
        Dim message As String = String.Empty
        Dim warning As String = "Fungsi pengambilan transaksi gagal. Periksa log aplikasi."
        Try
            Dim source As New clsTPM.TrCOAParameter()
            Dim loaded As Boolean
            If ddlModule.SelectedValue = String.Empty Then
                loaded = source.RetrieveCOATransactionParameter(ds, message)
            Else
                source.Form = ddlModule.SelectedValue
                loaded = source.RetrieveCOATransactionParameterByForm(ds, message)
            End If
            If Not loaded Then Throw New InvalidOperationException(message)
            warning = "Fungsi transaksi tidak mengembalikan tabel."
            If ds Is Nothing OrElse ds.Tables.Count = 0 Then Throw New InvalidOperationException(warning)

            warning = "Data diterima tetapi gagal ditampilkan di tabel."
            rptData.DataSource = ds.Tables(0).DefaultView
            rptData.DataBind()
            pnlWarning.Visible = False
        Catch ex As Exception
            rptData.DataSource = Nothing
            rptData.DataBind()
            lblWarning.Text = "Error COATransaction filter: " & ex.ToString()
            pnlWarning.Visible = True
        End Try
    End Sub
End Class
