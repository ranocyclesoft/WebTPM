Imports clsTPM
Imports System.Globalization
Public Class receipt_emkl_new
    Inherits System.Web.UI.Page
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        EnsureAddAccess()
        If Not IsPostBack Then
            LoadInvoices()
        End If
    End Sub
    Private Sub LoadInvoices()
        Dim service As New TrReceiptEMKL, data As New DataSet, message As String = Nothing
        If service.RetrieveEligibleInvoice(data, message) Then data.Tables(0).Columns.Add("DisplayText", GetType(String), "InvoiceNo + ' | ' + CustomerName + ' | ' + InvoiceType") : ddlInvoice.DataSource = data.Tables(0) : ddlInvoice.DataTextField = "DisplayText" : ddlInvoice.DataValueField = "Pk_InvoiceEMKL" : ddlInvoice.DataBind() : ddlInvoice.Items.Insert(0, New ListItem("Please Select", String.Empty)) Else ShowMessage(message)
    End Sub
    Protected Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        Dim invoiceId As Int64, sentDate, receivedDate As DateTime
        If Not Int64.TryParse(ddlInvoice.SelectedValue, invoiceId) Then ShowMessage("Invoice wajib dipilih.") : Return
        If Not DateTime.TryParseExact(txtSentDate.Text, "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, sentDate) Then ShowMessage("Sent date wajib diisi.") : Return
        Dim received As Nullable(Of DateTime) = Nothing
        If Not String.IsNullOrWhiteSpace(txtReceivedDate.Text) Then
            If Not DateTime.TryParseExact(txtReceivedDate.Text, "dd MMM yyyy", CultureInfo.InvariantCulture, DateTimeStyles.None, receivedDate) Then
                ShowMessage("Received date tidak valid.") : Return
            End If
            received = receivedDate
        End If
        Dim service As New TrReceiptEMKL With {.FkInvoiceEMKL = invoiceId, .SentDate = sentDate, .ReceivedDate = received, .ReceiverName = txtReceiverName.Text.Trim(), .Notes = txtNotes.Text.Trim(), .PICBy = Convert.ToString(Session("Username")), .PICBranch = Convert.ToInt64(Session("BranchId")), .PICPosition = Convert.ToInt64(Session("PositionId"))}, message As String = Nothing
        If service.Create(message) Then Response.Redirect("receipt_emkl_view.aspx") Else ShowMessage(message)
    End Sub
    Private Sub ShowMessage(v As String)
        pnlMessage.Visible = True
        lblMessage.Text = Server.HtmlEncode(v)
    End Sub
    Private Sub EnsureAddAccess()
        If Convert.ToBoolean(Session("isSysAdmin")) Then Return
        Dim menu = TryCast(Session("Menu"), DataSet) : If menu Is Nothing OrElse menu.Tables.Count = 0 Then Response.Redirect("~/access_denied")
        Dim rows = menu.Tables(0).Select("Link_Menu = 'receipt_emkl_view'") : If rows.Length = 0 OrElse Not Convert.ToBoolean(rows(0)("isAdd_GroupAccess")) Then Response.Redirect("~/access_denied")
    End Sub
End Class
